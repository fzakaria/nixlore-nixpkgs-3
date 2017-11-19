From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] xcbuild: use apple-sdk for headers
Date: Sun, 19 Nov 2017 00:29:31 +0000
Message-ID: <31809.patch.5b1bd052e0ff@nixpkgs.nixlore.dev>
In-Reply-To: <31809@nixpkgs.nixlore.dev>
References: <31809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31809/commits/5b1bd052e0ff7351b549b14ec9356b6ba199d638
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/sdk.nix     | 4 +++-
 pkgs/development/tools/xcbuild/wrapper.nix | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
index 169fd5f6ec66..3523f18ec08e 100644
--- a/pkgs/development/tools/xcbuild/sdk.nix
+++ b/pkgs/development/tools/xcbuild/sdk.nix
@@ -1,4 +1,4 @@
-{ stdenv, writeText, toolchainName, sdkName, xcbuild }:
+{ stdenv, writeText, toolchainName, sdkName, xcbuild, darwin }:
 
 let
 
@@ -27,5 +27,7 @@ stdenv.mkDerivation {
 
     mkdir -p $out/System/Library/CoreServices/
     plutil -convert xml1 -o $out/System/Library/CoreServices/SystemVersion.plist ${writeText "SystemVersion.plist" (builtins.toJSON SystemVersion)}
+
+    ln -s ${darwin.apple_sdk.sdk} $out/usr
   '';
 }
diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 9e92aec498db..d9a30890afb9 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation {
 
   passthru = {
     raw = xcbuild;
+    inherit sdk;
   };
 
   preferLocalBuild = true;
