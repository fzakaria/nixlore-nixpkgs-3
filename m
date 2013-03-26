From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] wis_go7007: Use kernel.dev instead of kernelDev
Date: Tue, 26 Mar 2013 01:51:25 +0000
Message-ID: <412.patch.b3eba985cba5@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412/commits/b3eba985cba59427cad5b4b779e1f7b6bfc322e1
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build, due to outdated header expectations

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 pkgs/os-specific/linux/wis-go7007/default.nix | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/os-specific/linux/wis-go7007/default.nix b/pkgs/os-specific/linux/wis-go7007/default.nix
index 7f27196ba6bd..309056391343 100644
--- a/pkgs/os-specific/linux/wis-go7007/default.nix
+++ b/pkgs/os-specific/linux/wis-go7007/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, kernelDev, ncurses, fxload}:
+{stdenv, fetchurl, kernel, ncurses, fxload}:
 
 let
 
@@ -12,7 +12,7 @@ let
 in   
 
 stdenv.mkDerivation {
-  name = "wis-go7007-0.9.8-${kernelDev.version}";
+  name = "wis-go7007-0.9.8-${kernel.version}";
 
   src = fetchurl {
     url = http://gentoo.osuosl.org/distfiles/wis-go7007-linux-0.9.8.tar.bz2;
@@ -47,16 +47,6 @@ stdenv.mkDerivation {
   '';
 
   preBuild = ''
-    # Urgh, we need the complete kernel sources for some header
-    # files.  So unpack the original kernel source tarball and copy
-    # the configured include directory etc. on top of it.
-    kernelVersion=$(cd ${kernelDev}/lib/modules && ls)
-    kernelBuild=$(echo ${kernelDev}/lib/modules/$kernelVersion/source)
-    tar xvfj ${kernelDev.src}
-    kernelSource=$(echo $(pwd)/linux-*)
-    cp -prd $kernelBuild/* $kernelSource
-
-    #includeDir=$out/lib/modules/$kernelVersion/source/include/linux
     includeDir=$TMPDIR/scratch
     substituteInPlace Makefile \
         --replace '$(DESTDIR)$(KSRC)/include/linux' $includeDir \
@@ -64,13 +54,17 @@ stdenv.mkDerivation {
     mkdir -p $includeDir
     mkdir -p $out/etc/hotplug/usb
     mkdir -p $out/etc/udev/rules.d
- 
-    makeFlagsArray=(KERNELSRC=$kernelSource \
-        FIRMWARE_DIR=$out/firmware FXLOAD=${fxload}/sbin/fxload \
-        DESTDIR=$out SKIP_DEPMOD=1 \
-        USE_UDEV=y)
   ''; # */
 
+  makeFlags = [
+    "KERNELSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "FIRMWARE_DIR=$(out)/firmware"
+    "FXLOAD=${fxload}/sbin/fxload}"
+    "DESTDIR=$(out)"
+    "SKIP_DEPMOD=1"
+    "USE_UDEV=y"
+  ];
+
   postInstall = ''
     mkdir -p $out/bin
     cp apps/gorecord apps/modet $out/bin/
