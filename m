From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: 6.4.2 -> 6.4.4
Date: Fri, 01 Jan 2027 16:39:25 +0000
Message-ID: <610218.patch.fae4b7d22dc0@nixpkgs.nixlore.dev>
In-Reply-To: <610218@nixpkgs.nixlore.dev>
References: <610218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610218/commits/fae4b7d22dc09e67b42037a61e061ab2bf8204d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forums.swift.org/t/announcing-swift-6-4-3/
https://forums.swift.org/t/announcing-swift-6-4-4/

(cherry picked from commit ffbb9d6e10712c01b23be0ff150a277be5f37bc0)
---
 .../swift/by-name/ll/llvmPackages/package.nix |  2 +-
 ...dlib-flags-from-the-wrapped-compiler.patch |  6 ++---
 pkgs/development/compilers/swift/sources.json | 24 +++++++++----------
 .../development/compilers/swift/swift-version |  2 +-
 4 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 73f3e0b2b2a3..e9c2290e9105 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -62,7 +62,7 @@ let
           llvmPackages = llvmPackages_19;
           patchOverrides = basePatchOverrides;
         };
-        "6.4.2" = {
+        "6.4.4" = {
           swiftLlvmVersion = "21.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
           llvmVersion = "21.1.6"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
           llvmPackages = llvmPackages_21;
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index ca3960adce35..64451d892fbe 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -113,9 +113,9 @@ index 2815b8baf4c..c2637f8e01f 100644
 +    addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
 +  }
 +
-   if (LangOpts.EnableCXXInterop) {
-     if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
-       invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
+   // With an immutable file system (e.g. clang include-tree), module maps are
+   // already captured by the dependency scanner and command-line module map
+   // files are dropped, so don't add the shim module map.
 diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
 index 5bc725811f7..48f8ee2712b 100644
 --- a/lib/ClangImporter/ClangIncludePaths.cpp
diff --git a/pkgs/development/compilers/swift/sources.json b/pkgs/development/compilers/swift/sources.json
index cca09b802c47..f42132b263bb 100644
--- a/pkgs/development/compilers/swift/sources.json
+++ b/pkgs/development/compilers/swift/sources.json
@@ -3,25 +3,25 @@
     "hash": "sha256-okJrYhn2LmRNV+Wn/QM1W6yxbt/s1X7L2kmUccxD74o="
   },
   "llvm-project": {
-    "hash": "sha256-2lq/gV7CmAqi36rR2cCrj6HgC440Im+M8S5Qkm0KoBU="
+    "hash": "sha256-7r73OcwjDLX5fpvBkl82b4is9mUH03P/8xQPmasDZWA="
   },
   "sourcekit-lsp": {
     "hash": "sha256-/uAkOzNRRFkUC+qYntBytcEcWWBEpH5hsko0LR3Skhs="
   },
   "swift": {
-    "hash": "sha256-73gK29lmLw5g5nxO43gfzRiCMz/Y4DPBLqyzeT6J4AE="
+    "hash": "sha256-lfgmY0h9E0gZnEprciLF2O+Nr6HUPFrWUpLiBbQtrMw="
   },
   "swift-build": {
-    "hash": "sha256-+wiDLuk+kcm6sXjOAfwz+iN38ccNF74WDEIxelgRVbk="
+    "hash": "sha256-1Yjwo25s/Oy4krXxdvxITbvTtUJYt04/EIXPj8cDsfg="
   },
   "swift-corelibs-foundation": {
-    "hash": "sha256-rvWdru7C9LfThJFhP7stFZRD8pN7uReoCx81ccugG54="
+    "hash": "sha256-bBWaT633aa47suOuyba1M3vqc92lLyq62tSdFTnyjMo="
   },
   "swift-corelibs-libdispatch": {
-    "hash": "sha256-JdzCl3+H1rwRRvEksMS/kAduidWpGYND4iYGdWG96Bo="
+    "hash": "sha256-PMm98aW2yJsUDysZ0CJFRyZ8/UZ5uJ14UytQ9KNBUeE="
   },
   "swift-corelibs-xctest": {
-    "hash": "sha256-eRBwBuC9Wyfib7n+t+hIhbOXmoc4TrdLXsdKC/1XC24="
+    "hash": "sha256-Z2T/ZkP7hWfWnSSsr8pvsROQJosqsx75ZhTz0+KIGEc="
   },
   "swift-docc": {
     "hash": "sha256-WtoAQHb+vT6QzsoYFnaotZxCQrgAteyfHsUWFi9nNXg=",
@@ -40,16 +40,16 @@
     "hash": "sha256-xqzjR+YdhbB8wN6OfzMPDh0lXj//dVd811gBJ3EwNL0="
   },
   "swift-experimental-string-processing": {
-    "hash": "sha256-mogaUT7SS33l8wChT3YgDNvRjRQX1aPV2dXJ/pKEhVo="
+    "hash": "sha256-cze1PkEMYui51/HzULfbsQwPinsj8wkQOQGKJ5yOOb8="
   },
   "swift-format": {
-    "hash": "sha256-V2fhM0b00uKZFd5dBYGDCOy1+Hqtr/QS8aIoI3PHIj8=",
+    "hash": "sha256-TKF21lOHp1ZzKVmVR38Pc15SIw0G/eGcXvV6oWopK0E=",
     "swiftpmDeps": {
       "hash": "sha256-p4YCMFzNL43AE36YJyRVwrx6z06HCUH0BRQ4dJsneic="
     }
   },
   "swift-foundation": {
-    "hash": "sha256-fD1alB3YjXaNC8l9w4zljAmuy3B3xwu7zFj82ZoxrJU="
+    "hash": "sha256-hQyqjUmxNR9jQQj5lvhpLpCxJ3jLou1JzR4xHDObcA0="
   },
   "swift-foundation-icu": {
     "hash": "sha256-+Syca40t4KYTs6Y0qgfntziUebEmHdq1tNNbLau4bwc="
@@ -61,18 +61,18 @@
     "hash": "sha256-gTCzlvrrQhTsl9FI04nU9vkv7ZB2kEGz487r+r+0w40="
   },
   "swift-package-manager": {
-    "hash": "sha256-93jh6k8oHqVCNqsChOEv77bdWHiksJmFXDdTBA+Hq58="
+    "hash": "sha256-RITu2Pf1Qh7kyhOm5h6PFi7jhjV8mwW3F/VAxp6LCSs="
   },
   "swift-syntax": {
     "hash": "sha256-qRs7x0c8RSIC7yXjUDnF6HaEhkWsXPeAoLa9Tc538cI="
   },
   "swift-testing": {
-    "hash": "sha256-zCduKN1MKCsPKJyyRZEW/t4lw5LBQrdt31wTn+qstN8="
+    "hash": "sha256-wxVA4wlbdls5J2Qg2w+Pb57X5sBCeFxMmNM1v+igne0="
   },
   "swift-tools-protocols": {
     "hash": "sha256-qhBb54P5aJ/BB1dEQcy78crxV/jGld25jNsusq3pVMw="
   },
   "swift-tools-support-core": {
-    "hash": "sha256-7gZxQOlklLEVjyxsPp543gajJm/I9F7AxbLYzbJJMQo="
+    "hash": "sha256-yPSvrSmrbYZLAxUzXYh96AQcdOgwo2QlcfeOWv8WpdI="
   }
 }
diff --git a/pkgs/development/compilers/swift/swift-version b/pkgs/development/compilers/swift/swift-version
index a4c853ea2ea6..49df80bfeb47 100644
--- a/pkgs/development/compilers/swift/swift-version
+++ b/pkgs/development/compilers/swift/swift-version
@@ -1 +1 @@
-6.4.2
+6.4.4
