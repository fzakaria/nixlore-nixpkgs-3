From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] handbrake: add Intel Quick Sync support
Date: Mon, 28 Dec 2026 14:59:55 +0000
Message-ID: <608525.patch.5c7b0e50d853@nixpkgs.nixlore.dev>
In-Reply-To: <608525@nixpkgs.nixlore.dev>
References: <608525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608525/commits/5c7b0e50d85328d38078623758e5207f9473e2a1
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass --enable-qsv and link libvpl, libva and libdrm on x86_64-linux.
The new useQsv argument turns it off.

Assisted-by: Claude Code 2.1.358 (claude-opus-5-6)
---
 pkgs/by-name/ha/handbrake/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 2fea659d1fd2..442338ae80cf 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -82,6 +82,11 @@
   udev,
   libgudev,
   hicolor-icon-theme,
+  # Intel Quick Sync Video
+  useQsv ? stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64,
+  libdrm,
+  libva,
+  libvpl,
   # FDK
   useFdk ? false,
   fdk_aac,
@@ -313,6 +318,11 @@ let
       libnotify
       udev
     ]
+    ++ optionals useQsv [
+      libdrm
+      libva
+      libvpl
+    ]
     ++ optional useFdk fdk_aac
     # NOTE: 2018-12-27: Handbrake supports nv-codec-headers for Linux only,
     # look at ./make/configure.py search "enable_nvenc"
@@ -323,14 +333,24 @@ let
       "--disable-df-verify"
     ]
     ++ optional (!useGtk) "--disable-gtk"
+    ++ optional useQsv "--enable-qsv"
     ++ optional useFdk "--enable-fdk-aac"
     ++ optional stdenv.hostPlatform.isDarwin "--disable-xcode"
     ++ optional stdenv.hostPlatform.isx86 "--harden";
 
     # NOTE: 2018-12-27: Check NixOS HandBrake test if changing
-    env.NIX_LDFLAGS = toString [
-      "-lx265"
-    ];
+    env.NIX_LDFLAGS = toString (
+      [
+        "-lx265"
+      ]
+      ++ optionals useQsv [
+        "-lva"
+        "-lva-drm"
+        "-lvpl"
+      ]
+    );
+    # libavutil/hwcontext_qsv.h includes <mfxvideo.h> without the vpl/ prefix
+    env.NIX_CFLAGS_COMPILE = optionalString useQsv "-I${lib.getDev libvpl}/include/vpl";
 
     # meson/ninja are used only for the subprojects, not the toplevel
     dontUseMesonConfigure = true;
