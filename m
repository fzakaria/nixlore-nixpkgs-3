From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] xcbuild: don't link sdk
Date: Sun, 19 Nov 2017 00:29:32 +0000
Message-ID: <31809.patch.515bf6b7be01@nixpkgs.nixlore.dev>
In-Reply-To: <31809@nixpkgs.nixlore.dev>
References: <31809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31809/commits/515bf6b7be0190dffdb9366c3fcdb9532d045202
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This linking doesn't have any effect and unnecessarily adds a dependency
---
 pkgs/development/tools/xcbuild/sdk.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
index 3523f18ec08e..169fd5f6ec66 100644
--- a/pkgs/development/tools/xcbuild/sdk.nix
+++ b/pkgs/development/tools/xcbuild/sdk.nix
@@ -1,4 +1,4 @@
-{ stdenv, writeText, toolchainName, sdkName, xcbuild, darwin }:
+{ stdenv, writeText, toolchainName, sdkName, xcbuild }:
 
 let
 
@@ -27,7 +27,5 @@ stdenv.mkDerivation {
 
     mkdir -p $out/System/Library/CoreServices/
     plutil -convert xml1 -o $out/System/Library/CoreServices/SystemVersion.plist ${writeText "SystemVersion.plist" (builtins.toJSON SystemVersion)}
-
-    ln -s ${darwin.apple_sdk.sdk} $out/usr
   '';
 }
