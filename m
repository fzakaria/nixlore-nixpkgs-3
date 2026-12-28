From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] handbrake: add VAAPI support
Date: Mon, 28 Dec 2026 14:59:58 +0000
Message-ID: <608525.patch.6afcfeac1f50@nixpkgs.nixlore.dev>
In-Reply-To: <608525@nixpkgs.nixlore.dev>
References: <608525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608525/commits/6afcfeac1f50d6c0aa2463aa11d2ef7e686a2b7c
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HandBrake 1.12.0 has VAAPI encoders but leaves them off by default. Pass
--enable-vaapi on Linux; the new useVaapi argument turns it off.
---
 pkgs/by-name/ha/handbrake/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 3b18b2eafeb5..86fd99e5e9b5 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -83,8 +83,10 @@
   # Intel Quick Sync Video
   useQsv ? stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64,
   libdrm,
-  libva,
   libvpl,
+  # VAAPI encoders, through ffmpeg
+  useVaapi ? stdenv.hostPlatform.isLinux,
+  libva,
   # FDK
   useFdk ? false,
   fdk_aac,
@@ -300,9 +302,9 @@ let
     ]
     ++ optionals useQsv [
       libdrm
-      libva
       libvpl
     ]
+    ++ optional (useQsv || useVaapi) libva
     ++ optional useFdk fdk_aac
     # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
     # look at ./make/configure.py search "enable_nvenc"
@@ -314,6 +316,7 @@ let
     ]
     ++ optional (!useGtk) "--disable-gtk"
     ++ optional useQsv "--enable-qsv"
+    ++ optional useVaapi "--enable-vaapi"
     ++ optional useFdk "--enable-fdk-aac"
     ++ optional stdenv.hostPlatform.isDarwin "--disable-xcode"
     ++ optional stdenv.hostPlatform.isx86 "--harden";
