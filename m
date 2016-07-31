From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gst-libav: fixes compilation
Date: Sun, 31 Jul 2016 14:47:17 +0000
Message-ID: <17401.patch.5a5da7d954c6@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401/commits/5a5da7d954c6a419b144cbdfc566323c376ddb8e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually depends on FFmpeg
---
 pkgs/development/libraries/gstreamer/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 3118caffb11a..d338d5d9ac68 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -1,4 +1,4 @@
-{ callPackage, libva-full }:
+{ callPackage, ffmpeg-full, libva-full }:
 
 rec {
   gstreamer = callPackage ./core { };
@@ -13,7 +13,10 @@ rec {
 
   gst-plugins-ugly = callPackage ./ugly { inherit gst-plugins-base; };
 
-  gst-libav = callPackage ./libav { inherit gst-plugins-base; };
+  gst-libav = callPackage ./libav {
+    inherit gst-plugins-base;
+    libav = ffmpeg-full;
+  };
 
   gnonlin = callPackage ./gnonlin { inherit gst-plugins-base; };
 
