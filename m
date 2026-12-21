From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] libass: enable libunibreak
Date: Mon, 21 Dec 2026 06:15:01 +0000
Message-ID: <605356.patch.b07ca81af279@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/b07ca81af279ca0cfac8bdd57ba372ad6f8db4d2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ac1199162deb..c34497fb31be 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -7,6 +7,8 @@
   freetype,
   fribidi,
   harfbuzz,
+  libunibreak,
+  libunibreakSupport ? true, # Ensure proper Unicode/CJK line-breaking support
   fontconfigSupport ? true,
   fontconfig ? null, # fontconfig support
   largeTilesSupport ? false, # Use larger tiles in the rasterizer
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
+    (lib.enableFeature libunibreakSupport "libunibreak")
     (lib.enableFeature fontconfigSupport "fontconfig")
     (lib.enableFeature largeTilesSupport "large-tiles")
   ];
@@ -44,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     harfbuzz
   ]
+  ++ lib.optional libunibreakSupport libunibreak
   ++ lib.optional fontconfigSupport fontconfig;
 
   meta = {
