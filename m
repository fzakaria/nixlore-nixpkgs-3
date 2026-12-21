From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 11:56:00 +0000
Message-ID: <605474.patch.411f98405bfb@nixpkgs.nixlore.dev>
In-Reply-To: <605474@nixpkgs.nixlore.dev>
References: <605474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605474/commits/411f98405bfb61c156ca044763004a1dbdaa3053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/im/imagemagick/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 941e1e1adadb..eb144c09d8fc 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -92,6 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     # coreutils for filetypes it doesn't natively support.
     "MVDelegate=${lib.getExe' coreutils "mv"}"
     "RMDelegate=${lib.getExe' coreutils "rm"}"
+    # Host delegate programs, which configure does not find in PATH
+    "TraceEncodeDelegate=${lib.getExe' potrace "potrace"}"
+    "WWWDecodeDelegate=${lib.getExe curl}"
     "--with-frozenpaths"
     "--with-gcc-arch=generic"
     (lib.withFeature librsvgSupport "rsvg")
@@ -103,12 +106,17 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeature ghostscriptSupport "gslib")
     (lib.withFeature fftwSupport "fftw")
   ]
+  ++ lib.optionals ghostscriptSupport [ "PSDelegate=${lib.getExe' ghostscript "gsx"}" ]
+  ++ lib.optionals librsvgSupport [ "RSVGDecodeDelegate=${lib.getExe librsvg}" ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
     # due to libxml2 being without DLLs ATM
     "--enable-static"
     "--disable-shared"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     libtool
