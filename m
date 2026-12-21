From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] qdng: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:59:11 +0000
Message-ID: <605516.patch.73a20f5e2319@nixpkgs.nixlore.dev>
In-Reply-To: <605516@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516/commits/73a20f5e23194e974052d3f30d542ab9bc6a05f7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/qd/qdng/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/qd/qdng/package.nix b/pkgs/by-name/qd/qdng/package.nix
index 70a4ea61aa61..9c4aed6097ad 100644
--- a/pkgs/by-name/qd/qdng/package.nix
+++ b/pkgs/by-name/qd/qdng/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   bison,
   flex,
   gfortran,
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-openmp"
     "--disable-gccopt"
+    "LIBXML2_CONFIG=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
   ];
 
   enableParallelBuilding = true;
@@ -43,14 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/lib
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     bison
     flex
     gfortran
+    protobuf_21 # protoc
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of qdng_cmdsrv and xml2simple
     blas
     bzip2
     fftw
