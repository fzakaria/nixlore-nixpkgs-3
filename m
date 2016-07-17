From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hfsevents: fix build
Date: Sun, 17 Jul 2016 19:26:05 +0000
Message-ID: <17046.patch.c45d85f7d2f8@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046/commits/c45d85f7d2f8a1edf4203ee825ac1d5e91482cf9
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated expression for this Darwin-only library prevents it from
actually building on Darwin. It is a requirement for building `stack`.
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dad8a9f8f42d..13af80a1cd68 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -206,7 +206,12 @@ self: super: {
 
   # hfsevents needs CoreServices in scope
   hfsevents = if pkgs.stdenv.isDarwin
-    then with pkgs.darwin.apple_sdk.frameworks; addBuildTool (addBuildDepends super.hfsevents [Cocoa]) CoreServices
+    then overrideCabal
+           (with pkgs.darwin.apple_sdk.frameworks;
+            addBuildTool (addBuildDepends super.hfsevents [Cocoa])
+                         CoreServices)
+           (_: { isLibrary = true;
+                 libraryHaskellDepends = with self; [ base cereal mtl text ]; })
     else super.hfsevents;
 
   # FSEvents API is very buggy and tests are unreliable. See
