From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] Faust: bugfix for 14.12
Date: Mon, 02 Mar 2015 08:18:04 +0000
Message-ID: <6626.patch.9c5856496da9@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/9c5856496da9a43b8658af58f4c4cd39799719c4
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use patchshebangs instead of manual patching
patch .faust2* as well as faust2*
---
 pkgs/applications/audio/faust/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/faust/default.nix b/pkgs/applications/audio/faust/default.nix
index 9d25573ccc81..cd115c76a8f0 100644
--- a/pkgs/applications/audio/faust/default.nix
+++ b/pkgs/applications/audio/faust/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     install tools/faust2appls/faustoptflags  $out/bin
     install tools/faust2appls/faust2alsa $out/bin
 
+    patchShebangs $out/bin
+
     wrapProgram $out/bin/faust2alsaconsole \
     --prefix PKG_CONFIG_PATH : ${alsaLib}/lib/pkgconfig \
     --set FAUSTLIB ${faust-compiler}/lib/faust \
@@ -41,17 +43,16 @@ stdenv.mkDerivation rec {
     --prefix PKG_CONFIG_PATH :  ${alsaLib}/lib/pkgconfig:$GTK_PKGCONFIG_PATHS \
     --set FAUSTLIB ${faust-compiler}/lib/faust \
     --set FAUSTINC ${faust-compiler}/include/ \
-    '' + stdenv.lib.optionalString (!gtkSupport) "rm $out/bin/faust2alsa"
+    ''
+    + stdenv.lib.optionalString (!gtkSupport) "rm $out/bin/faust2alsa"
   ;
 
   postInstall = ''
-    find $out/bin/ -name "faust2*" -type f | xargs sed "s@/bin/bash@${bash}/bin/bash@g" -i
-    sed -i "s@/bin/bash@${bash}/bin/bash@g" $out/bin/faustpath
     sed -e "s@\$FAUST_INSTALL /usr/local /usr /opt /opt/local@${faust-compiler}@g" -i $out/bin/faustpath
     sed -i "s@/bin/bash@${bash}/bin/bash@g" $out/bin/faustoptflags
-    find $out/bin/ -name "faust2*" -type f | xargs sed "s@pkg-config@${pkgconfig}/bin/pkg-config@g" -i
-    find $out/bin/ -name "faust2*" -type f | xargs sed "s@CXX=g++@CXX=${gcc}/bin/g++@g" -i
-    find $out/bin/ -name "faust2*" -type f | xargs sed "s@faust -i -a @${faust-compiler}/bin/faust -i -a ${faust-compiler}/lib/faust/@g" -i
+    find $out/bin/ -name "*faust2*" -type f | xargs sed "s@pkg-config@${pkgconfig}/bin/pkg-config@g" -i
+    find $out/bin/ -name "*faust2*" -type f | xargs sed "s@CXX=g++@CXX=${gcc}/bin/g++@g" -i
+    find $out/bin/ -name "*faust2*" -type f | xargs sed "s@faust -i -a @${faust-compiler}/bin/faust -i -a ${faust-compiler}/lib/faust/@g" -i
   '';
 
   meta = with stdenv.lib; {
