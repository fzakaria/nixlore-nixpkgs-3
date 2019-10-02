From: "Luke Clifton" <Luke.Clifton@cba.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Unconditionally addd AppKit dependency to barbly.
Date: Wed, 02 Oct 2019 04:42:30 +0000
Message-ID: <70222.patch.8cb29d4cf94b@nixpkgs.nixlore.dev>
In-Reply-To: <70222@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222/commits/8cb29d4cf94b663c7330bf96c04c563e77ae36da
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8f9527309f3c..b6359b82ae6c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -145,9 +145,7 @@ self: super: {
     then addBuildDepend super.halive pkgs.darwin.apple_sdk.frameworks.AppKit
     else super.halive;
 
-  barbly = if pkgs.stdenv.isDarwin
-    then addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit
-    else super.barbly;
+  barbly = addBuildDepend super.barbly pkgs.darwin.apple_sdk.frameworks.AppKit;
 
   # Hakyll's tests are broken on Darwin (3 failures); and they require util-linux
   hakyll = if pkgs.stdenv.isDarwin
