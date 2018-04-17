From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] live555: 2018-02-12 -> 2018-02-28
Date: Tue, 17 Apr 2018 02:22:24 +0000
Message-ID: <39037.patch.e956f22c3c84@nixpkgs.nixlore.dev>
In-Reply-To: <39037@nixpkgs.nixlore.dev>
References: <39037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39037/commits/e956f22c3c846df7e8a3a12c536658fcae735b21
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, we weren't building dynamic libraries so the only consumer (vlc)
was then unable to use this for anything anyway.

A few other cleanups.
---
 .../development/libraries/live555/default.nix | 46 ++++++++++---------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
index 1479f7b6153b..f9c488e746d6 100644
--- a/pkgs/development/libraries/live555/default.nix
+++ b/pkgs/development/libraries/live555/default.nix
@@ -1,40 +1,42 @@
-{ stdenv, fetchurl }:
+{ stdenv, lib, fetchurl }:
 
-# Based on https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD
 let
-  version = "2018.02.28";
-in
-stdenv.mkDerivation {
+  target = "linux-with-shared-libraries";
+
+in stdenv.mkDerivation rec {
   name = "live555-${version}";
+  version = "2018-02-28";
 
-  src = fetchurl { # the upstream doesn't provide a stable URL
-    url = "mirror://sourceforge/slackbuildsdirectlinks/live.${version}.tar.gz";
+  # old versions are aggressively purged from upstream
+  src = fetchurl {
+    url = "http://live555.com/liveMedia/public/live.${lib.replaceStrings [ "-" ] [ "." ] version}.tar.gz";
     sha256 = "0zi47asv1qmb09g321m02q684i3c90vci0mgkdh1mlmx2rbg1d1d";
   };
 
-  postPatch = "sed 's,/bin/rm,rm,g' -i genMakefiles"
-  + stdenv.lib.optionalString (stdenv ? glibc) ''
+  # Arch Linux does this but I don't know *why*
+  postPatch = ''
+    substituteInPlace genMakefiles \
+      --replace /bin/rm rm
 
-    substituteInPlace liveMedia/include/Locale.hh \
-      --replace '<xlocale.h>' '<locale.h>'
+    substituteInPlace config.${target} --replace \
+      '-DSOCKLEN_T' \
+      '-fPIC -DRTSPCLIENT_SYNCHRONOUS_INTERFACE=1 -DSOCKLEN_T'
   '';
 
   configurePhase = ''
-    sed \
-      -e 's/$(INCLUDES) -I. -O2 -DSOCKLEN_T/$(INCLUDES) -I. -O2 -I. -fPIC -DRTSPCLIENT_SYNCHRONOUS_INTERFACE=1 -DSOCKLEN_T/g' \
-      -i config.linux
+    runHook preConfigure
 
-    ./genMakefiles linux
-  '';
+    ./genMakefiles ${target}
 
-  installPhase = ''
-    for dir in BasicUsageEnvironment groupsock liveMedia UsageEnvironment; do
-      install -dm755 $out/{bin,lib,include/$dir}
-      install -m644 $dir/*.a "$out/lib"
-      install -m644 $dir/include/*.h* "$out/include/$dir"
-    done
+    runHook postConfigure
   '';
 
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "Set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP)";
     homepage = http://www.live555.com/liveMedia/;
