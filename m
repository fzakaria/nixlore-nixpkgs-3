From: "Brian McKenna" <brian@simpleenergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable experimental for gst-plugins-good
Date: Mon, 19 Jan 2015 05:51:52 +0000
Message-ID: <5840.patch.8c66a5e8c0ba@nixpkgs.nixlore.dev>
In-Reply-To: <5840@nixpkgs.nixlore.dev>
References: <5840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5840/commits/8c66a5e8c0ba7ed07730a64597229d084fba959c
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables v4l2sink, a way of piping input into v4l2loopback. This is
useful for using a phone camera as a webcam, for example.
---
 .../libraries/gstreamer/legacy/gst-plugins-good/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
index 0ca161e9ccf1..d4db4fa8de5c 100644
--- a/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
+++ b/pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./v4l.patch ./linux-headers-3.9.patch ];
 
-  configureFlags = "--disable-oss";
+  configureFlags = "--enable-experimental --disable-oss";
 
   buildInputs =
     [ pkgconfig glib gstreamer gst_plugins_base pulseaudio ]
