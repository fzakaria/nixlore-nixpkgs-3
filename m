From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixVersions.nix_2_34: drop
Date: Wed, 30 Dec 2026 17:16:41 +0000
Message-ID: <609506.patch.8db1a962cd9a@nixpkgs.nixlore.dev>
In-Reply-To: <609506@nixpkgs.nixlore.dev>
References: <609506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609506/commits/8db1a962cd9a4b30f6d5b9ab39e647d48c70c69f
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's about time for the chopping block.
---
 pkgs/tools/package-management/nix/default.nix | 63 ++++++-------------
 1 file changed, 18 insertions(+), 45 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index fa1b69d3ce43..2ae5df87f910 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -157,35 +157,6 @@ lib.makeExtensible (
   self:
   (
     {
-      nixComponents_2_34 =
-        (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.34.9";
-          inherit teams;
-          otherSplices = generateSplicesForNixComponents "nixComponents_2_34";
-          src = removeFunctionalTests commonDisabledTests (fetchFromGitHub {
-            owner = "NixOS";
-            repo = "nix";
-            tag = version;
-            hash = "sha256-ZJwg/qG4M1Impy774HKMZ3Hsq7vlBJy7sXl1fI9QDXI=";
-          });
-        }).appendPatches
-          [
-            # https://github.com/NixOS/nix/pull/17013 https://github.com/curl/curl/pull/24415#issuecomment-7622332478
-            (fetchpatch {
-              name = "nix-2.34-curl-8.24-pause-fix.patch";
-              url = "https://github.com/NixOS/nix/commit/717ecbcb2ab1c5f04638f29f5c3921551b738030.patch";
-              hash = "sha256-tTbEN17K9sI10iCVYeBFAATfMWvbv2NP8AD5hSTBNdg=";
-            })
-            # https://github.com/NixOS/nix/pull/16607
-            (fetchpatch {
-              name = "libutil-link-ntdll-on-windows.patch";
-              url = "https://github.com/NixOS/nix/commit/4b247ec7f961686e60da6f012e4e128e30e8c82f.patch";
-              hash = "sha256-WDx0xknyin7ayQUIA5Zafk2tEySVIVqUZ0RdsQKAN8Q=";
-            })
-          ];
-
-      nix_2_34 = addTests "nix_2_34" self.nixComponents_2_34.nix-everything;
-
       nixComponents_2_35 =
         (nixDependencies.callPackage ./modular/packages.nix rec {
           version = "2.35.6";
@@ -271,22 +242,24 @@ lib.makeExtensible (
         ) (lib.range 4 23)
       )
       // {
-        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_34.";
-        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_34.";
-        nixComponents_2_30 = throw "nixComponents_2_30 has been removed. use nixComponents_2_34.";
-        nixComponents_2_31 = throw "nixComponents_2_31 has been removed. use nixComponents_2_34.";
-        nixComponents_2_32 = throw "nixComponents_2_32 has been removed. use nixComponents_2_34.";
-        nixComponents_2_33 = throw "nixComponents_2_33 has been removed. use nixComponents_2_34.";
-        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_34.";
-        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_34.";
-        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_34.";
-        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_34.";
-        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_34.";
-        nix_2_29 = throw "nix_2_29 has been removed. use nix_2_34.";
-        nix_2_30 = throw "nix_2_30 has been removed. use nix_2_34.";
-        nix_2_31 = throw "nix_2_31 has been removed. use nix_2_34.";
-        nix_2_32 = throw "nix_2_32 has been removed. use nix_2_34.";
-        nix_2_33 = throw "nix_2_33 has been removed. use nix_2_34.";
+        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_35.";
+        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_35.";
+        nixComponents_2_30 = throw "nixComponents_2_30 has been removed. use nixComponents_2_35.";
+        nixComponents_2_31 = throw "nixComponents_2_31 has been removed. use nixComponents_2_35.";
+        nixComponents_2_32 = throw "nixComponents_2_32 has been removed. use nixComponents_2_35.";
+        nixComponents_2_33 = throw "nixComponents_2_33 has been removed. use nixComponents_2_35.";
+        nixComponents_2_34 = throw "nixComponents_2_34 has been removed. use nixComponents_2_35.";
+        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_35.";
+        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_35.";
+        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_35.";
+        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_35.";
+        nix_2_28 = throw "nix_2_28 has been removed. use nix_2_35.";
+        nix_2_29 = throw "nix_2_29 has been removed. use nix_2_35.";
+        nix_2_30 = throw "nix_2_30 has been removed. use nix_2_35.";
+        nix_2_31 = throw "nix_2_31 has been removed. use nix_2_35.";
+        nix_2_32 = throw "nix_2_32 has been removed. use nix_2_35.";
+        nix_2_33 = throw "nix_2_33 has been removed. use nix_2_35.";
+        nix_2_34 = throw "nix_2_34 has been removed. use nix_2_35.";
 
         minimum = throw "nixVersions.minimum has been removed. Use a specific version instead.";
         unstable = throw "nixVersions.unstable has been removed. use nixVersions.latest or the nix flake.";
