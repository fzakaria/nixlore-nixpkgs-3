From: "Joseph Morag" <jm4157@columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoom-us: add hidpiSupport option
Date: Mon, 23 Mar 2020 18:16:36 +0000
Message-ID: <83233.patch.96eda02e6712@nixpkgs.nixlore.dev>
In-Reply-To: <83233@nixpkgs.nixlore.dev>
References: <83233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83233/commits/96eda02e6712ff683e8a673e418dc36e381ee9ea
X-GitHub-Login: jmorag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/zoom-us/default.nix     | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index d47368a9cb25..1255165a2de9 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -8,6 +8,8 @@
 # Runtime
 , coreutils, libjpeg_turbo, pciutils, procps, utillinux
 , pulseaudioSupport ? true, libpulseaudio ? null
+# Double qt device pixel ratio if enabled
+, hidpiSupport ? false
 }:
 
 assert pulseaudioSupport -> libpulseaudio != null;
@@ -31,6 +33,10 @@ let
     sha256 = "0rm188844a10v8d6zgl2pnwsliwknawj09b02iabrvjw5w1lp6wl";
   };
 
+  desktopInvocation = "Exec=${
+      if hidpiSupport then "env QT_DEVICE_PIXEL_RATIO=2" else null
+    } $out/bin/zoom-us";
+
 in mkDerivation {
   pname = "zoom-us";
   inherit version;
@@ -82,7 +88,7 @@ in mkDerivation {
     # Desktop File
     cp ${desktopIntegration}/us.zoom.Zoom.desktop $out/share/applications
     substituteInPlace $out/share/applications/us.zoom.Zoom.desktop \
-        --replace "Exec=zoom" "Exec=$out/bin/zoom-us"
+        --replace "Exec=zoom" "${desktopInvocation}"
 
     # Appdata
     cp ${desktopIntegration}/us.zoom.Zoom.appdata.xml $out/share/appdata
