From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi + raspberrypi3 + hw acceleration
Date: Mon, 31 Dec 2018 13:52:25 +0000
Message-ID: <53124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53124
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've played around trying to get it to work, but it seems that raspberrypi firmware doesn't ship 64bit blobs so it can't work on aarch64.

```
diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
index 9272d3c8e26..c88343b1d16 100644
--- a/pkgs/applications/video/kodi/default.nix
+++ b/pkgs/applications/video/kodi/default.nix
@@ -16,7 +16,7 @@
 , sqlite, mysql, nasm, gnutls, libva, libdrm, wayland
 , curl, bzip2, zip, unzip, glxinfo, xdpyinfo
 , libcec, libcec_platform, dcadec, libuuid
-, libcrossguid, libmicrohttpd
+, libcrossguid, libmicrohttpd, raspberrypifw
 , bluez, doxygen, giflib, glib, harfbuzz, lcms2, libidn, libpthreadstubs, libtasn1, libXdmcp
 , libplist, p11-kit, zlib
 , dbusSupport ? true, dbus ? null
@@ -167,6 +167,17 @@ in stdenv.mkDerivation rec {
       "-DENABLE_INTERNAL_CROSSGUID=OFF"
       "-DENABLE_OPTICAL=ON"
       "-DLIRC_DEVICE=/run/lirc/lircd"
+      "-DPLATFORM=rbpi"
+      "-DCORE_SYSTEM_NAME=rbpi"
+      "-DCMAKE_PREFIX_PATH=${raspberrypifw}/vc"
+      "-DWITH_ARCH=arm"
+      "-DENABLE_VAAPI=OFF"
+      "-DENABLE_OPENGL=OFF"
+      "-DENABLE_X11=OFF"
+      "-DENABLE_VDPAU=OFF"
+      "-DENABLE_EVENTCLIENTS=ON"
+      "-DCPU=cortex-a53"
+      "-DENABLE_INTERNAL_CROSSGUID=ON"
     ];
 
     enableParallelBuilding = true;
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 8965e5d60d7..d06823130a4 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/share/raspberrypi/boot
     cp -R boot/* $out/share/raspberrypi/boot
+
+    mkdir -p $out/vc
+    cp -R opt/vc/* $out/vc
   '';
 
   meta = with stdenv.lib; {
```

There's also an issue with compilation, but that can probably be fixed with a simple cast patch.

For upstream work on 64bit hw accel see https://github.com/raspberrypi/firmware/issues/550?fbclid=IwAR14Z4nQFJwvt8TYp44HaSCdA949oBn1oDRcKmTQ3af8FMviD_IaaLvOaTU#issuecomment-450623596

Note that this will also require bumping kodi to 18 with ffmpeg, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53124
