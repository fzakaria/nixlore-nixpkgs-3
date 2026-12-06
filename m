From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.wine: also run on aarch64-linux
Date: Sun, 06 Dec 2026 13:55:30 +0000
Message-ID: <598316.patch.ce5b8df14ba1@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316/commits/ce5b8df14ba1dd4cf7821ff53631b64db2d51683
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wine.nix | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/wine.nix b/nixos/tests/wine.nix
index e1b0ebd3feae..50a186199ede 100644
--- a/nixos/tests/wine.nix
+++ b/nixos/tests/wine.nix
@@ -14,6 +14,8 @@ let
 
   hello32 = "${pkgs.pkgsCross.mingw-msvcrt-i686.hello}/bin/hello.exe";
   hello64 = "${pkgs.pkgsCross.mingw-msvcrt-x86_64.hello}/bin/hello.exe";
+  helloArm64ec = "${pkgs.pkgsCross.mingw-ucrt-arm64ec.hello}/bin/hello.exe";
+  helloArm64 = "${pkgs.pkgsCross.mingw-ucrt-aarch64.hello}/bin/hello.exe";
 
   makeWineTest = packageSet: exes: variant: rec {
     name = "${packageSet}-${variant}";
@@ -60,17 +62,34 @@ let
     "wayland"
   ];
 
+  excludedVariants = [
+    # This wayland combination times out after spending many hours.
+    # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
+    "wayland"
+  ]
+  # TODO: Drop once Wine 12.0 is the stable release.
+  # Wine 11.0 does not support ARM64EC. Only run the tests on Wine 11.23 or newer.
+  ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch64 [
+    "base"
+    "full"
+    "minimal"
+  ];
+
 in
 listToAttrs (
-  map (makeWineTest "winePackages" [ hello32 ]) variants
+  lib.optionals (!pkgs.stdenv.hostPlatform.isAarch64) (
+    map (makeWineTest "winePackages" [ hello32 ]) variants
+  )
   ++ optionals pkgs.stdenv.hostPlatform.is64bit (
-    map
-      (makeWineTest "wineWow64Packages" [
+    map (makeWineTest "wineWow64Packages" (
+      lib.optionals pkgs.stdenv.hostPlatform.isx86_64 [
         hello32
         hello64
-      ])
-      # This wayland combination times out after spending many hours.
-      # https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.wine.wineWowPackages-wayland.x86_64-linux
-      (lib.remove "wayland" variants)
+      ]
+      ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch64 [
+        helloArm64
+        helloArm64ec
+      ]
+    )) (lib.subtractLists excludedVariants variants)
   )
 )
