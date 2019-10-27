From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] treewide: fix sconsFlags handling
Date: Sun, 27 Oct 2019 10:48:41 +0000
Message-ID: <72074.patch.c1854d86168c@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/c1854d86168c4036656ed76edf05cc66ad244dc0
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/fluxus/default.nix |  5 ++---
 pkgs/development/libraries/serf/default.nix   | 18 +++++++++-------
 .../development/libraries/swiften/default.nix |  6 ++----
 .../tools/build-managers/scons/setup-hook.sh  | 10 ++++-----
 pkgs/development/tools/godot/default.nix      |  7 +++----
 pkgs/development/tools/nsis/default.nix       |  2 +-
 pkgs/games/globulation/default.nix            | 21 +++++++++++--------
 pkgs/games/the-powder-toy/default.nix         |  2 +-
 pkgs/misc/emulators/fceux/default.nix         |  7 ++++++-
 pkgs/servers/gpsd/default.nix                 |  5 ++---
 pkgs/servers/nosql/mongodb/mongodb.nix        |  5 ++---
 pkgs/servers/sql/mariadb/galera/default.nix   |  6 +++++-
 12 files changed, 52 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/graphics/fluxus/default.nix b/pkgs/applications/graphics/fluxus/default.nix
index e31b5fae9c4d..2fe9efe5595e 100644
--- a/pkgs/applications/graphics/fluxus/default.nix
+++ b/pkgs/applications/graphics/fluxus/default.nix
@@ -78,10 +78,9 @@ stdenv.mkDerivation rec {
     "RacketLib=${racket}/lib/racket"
     "LIBPATH=${stdenv.lib.makeLibraryPath libs}"
     "DESTDIR=build"
+    "Prefix=${placeholder "out"}"
   ];
-  configurePhase = ''
-    sconsFlags+=" Prefix=$out"
-  '';
+
   installPhase = ''
     mkdir -p $out
     cp -r build$out/* $out/
diff --git a/pkgs/development/libraries/serf/default.nix b/pkgs/development/libraries/serf/default.nix
index 3fd47125bcb3..0aa738d72055 100644
--- a/pkgs/development/libraries/serf/default.nix
+++ b/pkgs/development/libraries/serf/default.nix
@@ -17,14 +17,18 @@ stdenv.mkDerivation rec {
 
   prefixKey = "PREFIX=";
 
+  sconsFlags = [
+    "OPENSSL=${openssl}"
+    "ZLIB=${zlib}"
+  ] ++ stdenv.lib.optional (!stdenv.isCygwin)
+    "GSSAPI=${kerberos.dev}";
+
   preConfigure = ''
-    sconsFlags+=" APR=$(echo ${apr.dev}/bin/*-config)"
-    sconsFlags+=" APU=$(echo ${aprutil.dev}/bin/*-config)"
-    sconsFlags+=" CC=$CC"
-    sconsFlags+=" OPENSSL=${openssl}"
-    sconsFlags+=" ZLIB=${zlib}"
-  '' + stdenv.lib.optionalString (!stdenv.isCygwin) ''
-    sconsFlags+=" GSSAPI=${kerberos.dev}"
+    sconsFlags+=(
+      "APR=$(echo ${apr.dev}/bin/*-config)"
+      "APU=$(echo ${aprutil.dev}/bin/*-config)"
+      "CC=$CC"
+    )
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/libraries/swiften/default.nix b/pkgs/development/libraries/swiften/default.nix
index edf882894a5b..d124fb6e989e 100644
--- a/pkgs/development/libraries/swiften/default.nix
+++ b/pkgs/development/libraries/swiften/default.nix
@@ -20,10 +20,8 @@ stdenv.mkDerivation rec {
     "boost_libdir=${boost.out}/lib"
     "boost_bundled_enable=false"
   ];
-  preInstall = ''
-    installTargets="$out"
-    installFlags+=" SWIFT_INSTALLDIR=$out"
-  '';
+  installFlags = [ "SWIFT_INSTALLDIR=${placeholder "out"}" ];
+  installTargets = [ "${placeholder "out"}" ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/tools/build-managers/scons/setup-hook.sh b/pkgs/development/tools/build-managers/scons/setup-hook.sh
index 0b908f68286b..76e6deb32891 100644
--- a/pkgs/development/tools/build-managers/scons/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/scons/setup-hook.sh
@@ -11,8 +11,8 @@ sconsBuildPhase() {
 
     local flagsArray=(
       ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
-      $sconsFlags ${sconsFlagsArray[@]}
-      $buildFlags ${buildFlagsArray[@]}
+      ${sconsFlags[@]}
+      ${buildFlags[@]} ${buildFlagsArray[@]}
     )
 
     echoCmd 'build flags' "${flagsArray[@]}"
@@ -33,8 +33,8 @@ sconsInstallPhase() {
     fi
 
     local flagsArray=(
-        $sconsFlags ${sconsFlagsArray[@]}
-        $installFlags ${installFlagsArray[@]}
+        ${sconsFlags[@]}
+        ${installFlags[@]} ${installFlagsArray[@]}
         ${installTargets:-install}
     )
 
@@ -60,7 +60,7 @@ sconsCheckPhase() {
     else
         local flagsArray=(
             ${enableParallelChecking:+-j${NIX_BUILD_CORES}}
-            $sconsFlags ${sconsFlagsArray[@]}
+            ${sconsFlags[@]}
             ${checkFlagsArray[@]}
         )
 
diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 832d30ee8e87..09ddb94fa5fa 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -33,10 +33,9 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  sconsFlags = "target=release_debug platform=x11";
-  preConfigure = ''
-    sconsFlags+=" ${lib.concatStringsSep " " (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)}"
-  '';
+  sconsFlags = [
+    "target=release_debug" "platform=x11"
+  ] ++ (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options);
 
   outputs = [ "out" "dev" "man" ];
 
diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 683d07ed4964..96e7b1df7131 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
 
   preBuild = ''
-    sconsFlagsArray+=("PATH=$PATH")
+    sconsFlags+=("PATH=$PATH")
   '';
 
   prefixKey = "PREFIX=";
diff --git a/pkgs/games/globulation/default.nix b/pkgs/games/globulation/default.nix
index fae87423b18a..5169523332ca 100644
--- a/pkgs/games/globulation/default.nix
+++ b/pkgs/games/globulation/default.nix
@@ -19,11 +19,13 @@ stdenv.mkDerivation rec {
     sha256 = "1f0l2cqp2g3llhr9jl6jj15k0wb5q8n29vqj99xy4p5hqs78jk8g";
   };
 
-  patches = [ ./header-order.patch ./public-buildproject.patch
+  patches = [
+    ./header-order.patch
+    ./public-buildproject.patch
     (fetchpatch {
-	  url = https://bitbucket.org/giszmo/glob2/commits/c9dc715624318e4fea4abb24e04f0ebdd9cd8d2a/raw;
-	  sha256 = "0017xg5agj3dy0hx71ijdcrxb72bjqv7x6aq7c9zxzyyw0mkxj0k";
-	})
+      url = https://bitbucket.org/giszmo/glob2/commits/c9dc715624318e4fea4abb24e04f0ebdd9cd8d2a/raw;
+      sha256 = "0017xg5agj3dy0hx71ijdcrxb72bjqv7x6aq7c9zxzyyw0mkxj0k";
+    })
   ];
 
   postPatch = ''
@@ -35,11 +37,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ sconsPackages.scons_3_0_1 ];
   buildInputs = [ libGLU libGL SDL SDL_ttf SDL_image zlib SDL_net speex libvorbis libogg boost fribidi bsdiff ];
 
-  postConfigure = ''
-    sconsFlags+=" BINDIR=$out/bin"
-    sconsFlags+=" INSTALLDIR=$out/share/globulation2"
-    sconsFlags+=" DATADIR=$out/share/globulation2/glob2"
-  '';
+  sconsFlags = [
+    "BINDIR=${placeholder "out"}/bin"
+    "INSTALLDIR=${placeholder "out"}/share/globulation2"
+    "DATADIR=${placeholder "out"}/share/globulation2/glob2"
+  ];
 
   env.NIX_LDFLAGS = "-lboost_system";
 
@@ -49,5 +51,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.gpl3;
   };
+
   passthru.updateInfo.downloadPage = "http://globulation2.org/wiki/Download_and_Install";
 }
diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index b0901fcb9a0f..e9acf66017be 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL2 lua fftwFloat zlib bzip2 ];
 
-  sconsFlags = "--tool=";
+  sconsFlags = [ "--tool=" ];
 
   installPhase = ''
     install -Dm 755 build/powder* "$out/bin/powder"
diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
index 58a6a1dd4422..bd4d0f357054 100644
--- a/pkgs/misc/emulators/fceux/default.nix
+++ b/pkgs/misc/emulators/fceux/default.nix
@@ -16,7 +16,12 @@ stdenv.mkDerivation {
     zlib SDL lua5_1
   ];
 
-  sconsFlags = "OPENGL=false GTK=false CREATE_AVI=false LOGO=false";
+  sconsFlags = [
+    "OPENGL=false"
+    "GTK=false"
+    "CREATE_AVI=false"
+    "LOGO=false"
+  ];
   prefixKey = "--prefix=";
 
   # sed allows scons to find libraries in nix.
diff --git a/pkgs/servers/gpsd/default.nix b/pkgs/servers/gpsd/default.nix
index 8ea060a82552..ef9b92c7df27 100644
--- a/pkgs/servers/gpsd/default.nix
+++ b/pkgs/servers/gpsd/default.nix
@@ -51,9 +51,6 @@ stdenv.mkDerivation rec {
   preBuild = ''
     patchShebangs .
     sed -e "s|systemd_dir = .*|systemd_dir = '$out/lib/systemd/system'|" -i SConstruct
-
-    sconsFlags+=" udevdir=$out/lib/udev"
-    sconsFlags+=" python_libdir=$out/lib/${python2Packages.python.libPrefix}/site-packages"
   '';
 
   sconsFlags = [
@@ -61,6 +58,8 @@ stdenv.mkDerivation rec {
     "gpsd_user=${gpsdUser}"
     "gpsd_group=${gpsdGroup}"
     "systemd=yes"
+    "udevdir=${placeholder "out"}/lib/udev"
+    "python_libdir=${placeholder "out"}/lib/${python2Packages.python.libPrefix}/site-packages"
   ];
 
   preCheck = ''
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 439b702ddad2..bf27d265b214 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -86,10 +86,9 @@ in stdenv.mkDerivation rec {
   ] ++ map (lib: "--use-system-${lib}") system-libraries;
 
   preBuild = ''
-    sconsFlags+=" CC=$CC"
-    sconsFlags+=" CXX=$CXX"
+    sconsFlags+=("CC=$CC" "CXX=$CXX")
   '' + optionalString stdenv.isAarch64 ''
-    sconsFlags+=" CCFLAGS='-march=armv8-a+crc'"
+    sconsFlags+=("CCFLAGS='-march=armv8-a+crc'")
   '';
 
   preInstall = ''
diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
index 73d37ba11a22..f568ac7f195b 100644
--- a/pkgs/servers/sql/mariadb/galera/default.nix
+++ b/pkgs/servers/sql/mariadb/galera/default.nix
@@ -34,7 +34,11 @@ in stdenv.mkDerivation {
     export LIBPATH="${galeraLibs}/lib"
   '';
 
-  sconsFlags = "ssl=1 system_asio=1 strict_build_flags=0";
+  sconsFlags = [
+    "ssl=1"
+    "system_asio=1"
+    "strict_build_flags=0"
+  ];
 
   enableParallelBuilding = true;
 
