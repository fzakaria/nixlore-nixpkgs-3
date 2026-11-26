From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] heroic: add Wine runtime libraries
Date: Thu, 26 Nov 2026 01:45:01 +0000
Message-ID: <593389.patch.f1111f0b6f3b@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/f1111f0b6f3b886c93480ba1d6493c0cce0a9476
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014501.oTMJPmdVWljTPwXaRo0vIqK5GV5kpj6eS6hU2qhK8K8@z>

---
 pkgs/by-name/he/heroic/package.nix | 41 +++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 21f4952be9dc..f7d62f0e0942 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -37,8 +37,47 @@ steam.buildRuntimeEnv {
     ]
     ++ extraPkgs pkgs;
 
+  extraLibraries =
+    pkgs:
+    with pkgs;
+    [
+      alsa-lib
+      cups
+      dbus
+      fontconfig
+      freetype
+      gnutls
+      gst_all_1.gst-libav
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-ugly
+      gst_all_1.gstreamer
+      libgphoto2
+      libkrb5
+      libpcap
+      libpulseaudio
+      libusb1
+      libv4l
+      libxkbcommon
+      libx11
+      libxcomposite
+      libxcursor
+      libxext
+      libxfixes
+      libxi
+      libxinerama
+      libxrandr
+      libxrender
+      ocl-icd
+      SDL2
+      sane-backends
+      unixodbc
+      wayland
+    ]
+    ++ extraLibraries pkgs;
+
   inherit
-    extraLibraries
     extraEnv
     extraProfile
     extraPreBwrapCmds
