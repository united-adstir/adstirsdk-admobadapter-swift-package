// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "AdstirSDKAdMobAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AdstirAdsAdMobAdapter",
            targets: ["AdstirAdsAdMobAdapterTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            "12.0.0"..<"14.0.0"
        ),
        .package(
            url: "https://github.com/united-adstir/adstirsdk-swift-package.git",
            exact: "2.17.10"
        )
    ],
    targets: [
        .target(
            name: "AdstirAdsAdMobAdapterTarget",
            dependencies: [
                .target(name: "AdstirAdsAdMobAdapter"),
                .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
                .product(name: "AdstirAds", package: "adstirsdk-swift-package"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AdstirAdsAdMobAdapter",
            url: "https://dl.ad-stir.com/sdk/spm/2.17.10/AdMobMediationAdapterAdstirAds.xcframework.zip",
            checksum: "1f4010f17c04dc504bbb9cdbe9f65ca0846f667d8168baaa7c5933b122059647"
        ),
    ]
)
