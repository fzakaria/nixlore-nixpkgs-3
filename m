From: "ikv-ops" <318272516+ikv-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: enable SVT-AV1 encoder
Date: Mon, 28 Dec 2026 13:27:41 +0000
Message-ID: <608480.patch.b45ed7392351@nixpkgs.nixlore.dev>
In-Reply-To: <608480@nixpkgs.nixlore.dev>
References: <608480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608480/commits/b45ed7392351d583818909a00d79fd7c6f64898f
X-GitHub-Login: ikv-ops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 10cd1a4ef618..009b36857860 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -12,6 +12,7 @@
   libxml2,
   dav1d,
   libyuv,
+  svt-av1,
   gdk-pixbuf,
   makeWrapper,
   gtest,
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DBUILD_SHARED_LIBS=ON"
     "-DAVIF_CODEC_AOM=SYSTEM" # best encoder (slow but small)
     "-DAVIF_CODEC_DAV1D=SYSTEM" # best decoder (fast)
+    "-DAVIF_CODEC_SVT=SYSTEM"
     "-DAVIF_BUILD_APPS=ON"
     "-DAVIF_BUILD_GDK_PIXBUF=ON"
     "-DAVIF_LIBSHARPYUV=SYSTEM"
@@ -87,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     dav1d
     libaom
     libyuv
+    svt-av1
   ];
 
   strictDeps = true;
