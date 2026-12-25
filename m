From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dart.flutter_webrtc: url: libwebrtc -> webrtc-build
Date: Fri, 25 Dec 2026 23:00:49 +0000
Message-ID: <607431.patch.a37cf9034731@nixpkgs.nixlore.dev>
In-Reply-To: <607431@nixpkgs.nixlore.dev>
References: <607431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607431/commits/a37cf9034731843e9a11746b60aedd6b6d19c6e7
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225230049.UGTxdsOGcejV48HXHpQd_mFyk--27BZAsKZgRzlodQE@z>

upstream change (took a while to notice the url change): https://github.com/flutter-webrtc/flutter-webrtc/pull/2296/changes/02a9f13519d290e15381c9a3d9fe8e5ca5c22cbe
---
 .../dart/package-source-builders/flutter_webrtc/default.nix     | 2 +-
 .../flutter_webrtc/fetch-webrtc-version.sh                      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix
index 1ece43519684..9cd8aad854c6 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/default.nix
@@ -42,7 +42,7 @@ let
           Package 'flutter_webrtc' is not supported on ${stdenvNoCC.hostPlatform} platforms.
         '');
 
-      url = "https://github.com/webrtc-sdk/libwebrtc/releases/download/${info.version}/libwebrtc-${arch}-release.zip";
+      url = "https://github.com/webrtc-sdk/webrtc-build/releases/download/${info.version}/libwebrtc-${arch}-release.zip";
       hash = info.hashes.${arch};
     in
     applyPatches {
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
index 15c1792434f8..9d104c892828 100755
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_webrtc/fetch-webrtc-version.sh
@@ -53,7 +53,7 @@ get_libwebrtc_version() {
 get_libwebrtc_hash() {
   local platform="$1"
   local version="$2"
-  local url="https://github.com/webrtc-sdk/libwebrtc/releases/download/${version}/libwebrtc-${platform}-release.zip"
+  local url="https://github.com/webrtc-sdk/webrtc-build/releases/download/${version}/libwebrtc-${platform}-release.zip"
 
   local hash
   hash=$(nix-prefetch-url --unpack --name "$(basename "$url")" "$url")
