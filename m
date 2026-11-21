From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] servarr-ffmpeg: drop
Date: Sat, 21 Nov 2026 12:31:24 +0000
Message-ID: <591265.patch.4557b83d1967@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4557b83d1967bd01b8513ed11b8c99e024d29297
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/servarr-ffmpeg/package.nix | 115 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 2 files changed, 1 insertion(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/se/servarr-ffmpeg/package.nix

diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
deleted file mode 100644
index bd64094bc982..000000000000
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  ffmpeg-headless,
-  fetchFromGitHub,
-  fetchpatch2,
-  lib,
-}:
-
-let
-  version = "5.1.10";
-in
-
-(ffmpeg-headless.override {
-  inherit version; # Important! This sets the ABI.
-
-  # Fetch commit hash from this repository: https://github.com/Servarr/ffmpeg-build
-  # Compare build logs to upstream logs here: https://dev.azure.com/Servarr/Servarr/_build?definitionId=15
-  source = fetchFromGitHub {
-    owner = "Servarr";
-    repo = "FFmpeg";
-    rev = "9eecad42d64ab888b9bb366df998b5b7cac0e2bc";
-    hash = "sha256-8qXQIbBNFRX3HsEHD2m4STHyxALqTSoIkKrVLc6vX/4=";
-  };
-
-  buildFfmpeg = false;
-  buildFfplay = false;
-  buildAvdevice = false;
-  buildAvfilter = false;
-  buildPostproc = false;
-  buildSwresample = false;
-  buildSwscale = false;
-
-  withAlsa = false;
-  withAmf = false;
-  withAom = false;
-  withAss = false;
-  withBluray = false;
-  withBzlib = false;
-  withCudaLLVM = false;
-  withCuvid = false;
-  withDrm = false;
-  withGmp = false;
-  withNetwork = false;
-  withNvcodec = false;
-  withFontconfig = false;
-  withFreetype = false;
-  withFribidi = false;
-  withGnutls = false;
-  withIconv = false;
-  withLzma = false;
-  withMp3lame = false;
-  withOpencl = false;
-  withOpenjpeg = false;
-  withOpenmpt = false;
-  withOpus = false;
-  withRist = false;
-  withSoxr = false;
-  withSpeex = false;
-  withSrt = false;
-  withSsh = false;
-  withSvtav1 = false;
-  withTheora = false;
-  withV4l2 = false;
-  withVaapi = false;
-  withVidStab = false;
-  withVorbis = false;
-  withVpx = false;
-  withVulkan = false;
-  withWebp = false;
-  withX264 = false;
-  withX265 = false;
-  withXml2 = false;
-  withXvid = false;
-  withZimg = false;
-  withZlib = false;
-  withZvbi = false;
-}).overrideAttrs
-  (old: {
-    pname = "servarr-ffmpeg";
-
-    patches = old.patches ++ [
-      (fetchpatch2 {
-        name = "fix_build_failure_due_to_libjxl_version_to_new";
-        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/75b1a555a70c178a9166629e43ec2f6250219eb2";
-        hash = "sha256-+2kzfPJf5piim+DqEgDuVEEX5HLwRsxq0dWONJ4ACrU=";
-      })
-    ];
-
-    configureFlags = old.configureFlags ++ [
-      "--extra-version=Servarr"
-
-      # https://github.com/Servarr/ffmpeg-build/blob/bc29af6f0bf84bf9253d4d462611b1dc31ee688e/common.sh#L15-L45
-
-      # Disable unused functionalities
-      "--disable-encoders"
-      "--disable-muxers"
-      "--disable-protocols"
-      "--disable-bsfs"
-
-      # FFMpeg options - enable what we need
-      "--enable-protocol=file"
-      "--enable-bsf=av1_frame_split"
-      "--enable-bsf=av1_frame_merge"
-      "--enable-bsf=av1_metadata"
-    ];
-
-    doCheck = false;
-
-    meta = {
-      inherit (old.meta) license pkgConfigModules;
-      mainProgram = "ffprobe";
-      description = "${old.meta.description} (Servarr fork)";
-      homepage = "https://github.com/Servarr/FFmpeg";
-      maintainers = with lib.maintainers; [ nyanloutre ];
-    };
-  })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ecad3581d5e..169fb8cbaffb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2555,6 +2555,7 @@ mapAliases {
   sequeler = throw "'sequeler' has been removed as it depended on the unmaintained libgda database client library"; # Added 2026-10-25
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
   sequoia-sqop = sequoia-sop; # Added 2026-01-23
+  servarr-ffmpeg = throw "servarr-ffmpeg has been removed due to lack of maintenance"; # Added 2026-12-07
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
