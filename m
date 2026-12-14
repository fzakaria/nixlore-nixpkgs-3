From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: unvendor libxslt again, now that our libxslt is no longer vulnerable thanks to df8291e
Date: Mon, 14 Dec 2026 16:46:00 +0000
Message-ID: <602390.patch.135fa7342cbe@nixpkgs.nixlore.dev>
In-Reply-To: <602390@nixpkgs.nixlore.dev>
References: <602390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602390/commits/135fa7342cbe61bf85789b26fab3e6716cd83074
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 27bbdf453d73770f3739cd1e4951bdf9bc66546f.
---
 .../networking/browsers/chromium/common.nix   | 20 -------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index eb14bacaf473..64c200657925 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -156,14 +156,6 @@ let
     in
     attrs: lib.concatStringsSep " " (lib.attrValues (lib.mapAttrs toFlag attrs));
 
-  # Our libxslt is vulnerable to [CVE-2026-125350] (zero-day) and other CVEs the vendored
-  # version in chromium carries [patches] for. Exclude electron for now to spare us some
-  # rebuilds and because electon did not backport and release the fix for CVE-2026-125350 yet.
-  #
-  # [CVE-2026-125350]: https://chromium-review.googlesource.com/c/chromium/src/+/8762073
-  # [patches]: https://chromium.googlesource.com/chromium/src/+/refs/tags/157.0.8103.50/third_party/libxslt/chromium/
-  withSystemXslt = isElectron;
-
   # https://source.chromium.org/chromium/chromium/src/+/master:build/linux/unbundle/replace_gn_files.py
   gnSystemLibraries = [
     # TODO:
@@ -177,12 +169,8 @@ let
     # //third_party/libavif:libavif_enc(//build/toolchain/linux/unbundle:default)
     #   needs //third_party/libwebp:libwebp_sharpyuv(//build/toolchain/linux/unbundle:default)
     # "libwebp"
-  ]
-  ++ lib.optionals withSystemXslt [
     "libxml"
     "libxslt" # depends on libxml, always remove or re-add as a pair
-  ]
-  ++ [
     # "opus"
   ];
 
@@ -525,12 +513,8 @@ let
       libusb1
       re2
       ffmpeg
-    ]
-    ++ lib.optionals withSystemXslt [
       libxslt
       libxml2
-    ]
-    ++ [
       nasm
       nspr
       nss
@@ -583,12 +567,8 @@ let
       libusb1
       re2
       ffmpeg
-    ]
-    ++ lib.optionals withSystemXslt [
       libxslt
       libxml2
-    ]
-    ++ [
       nasm
       nspr
       nss
