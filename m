From: =?utf-8?q?Timoth=C3=A9e_Jourde?= <itim.lcf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openspace: 0.11.1 -> 0.14.0
Date: Fri, 31 May 2019 11:09:28 +0000
Message-ID: <62300.patch.92dcf3a3e520@nixpkgs.nixlore.dev>
In-Reply-To: <62300@nixpkgs.nixlore.dev>
References: <62300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62300/commits/92dcf3a3e520177e59748bfa66193137fb4eaad1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/astronomy/openspace/assets.patch  | 100 -----------
 .../science/astronomy/openspace/config.patch  |  49 -----
 .../astronomy/openspace/constexpr.patch       |  91 ----------
 .../science/astronomy/openspace/default.nix   | 167 ++++++++++--------
 .../science/astronomy/openspace/glext.patch   |  36 ++++
 .../astronomy/openspace/openspace.desktop     |  14 ++
 .../science/astronomy/openspace/vrpn.patch    |  13 --
 7 files changed, 144 insertions(+), 326 deletions(-)
 delete mode 100644 pkgs/applications/science/astronomy/openspace/assets.patch
 delete mode 100644 pkgs/applications/science/astronomy/openspace/config.patch
 delete mode 100644 pkgs/applications/science/astronomy/openspace/constexpr.patch
 create mode 100644 pkgs/applications/science/astronomy/openspace/glext.patch
 create mode 100644 pkgs/applications/science/astronomy/openspace/openspace.desktop
 delete mode 100644 pkgs/applications/science/astronomy/openspace/vrpn.patch

diff --git a/pkgs/applications/science/astronomy/openspace/assets.patch b/pkgs/applications/science/astronomy/openspace/assets.patch
deleted file mode 100644
index 38c17ad4593a..000000000000
--- a/pkgs/applications/science/astronomy/openspace/assets.patch
+++ /dev/null
@@ -1,100 +0,0 @@
-diff --git a/data/assets/scene/solarsystem/planets/jupiter/jup310.asset b/data/assets/scene/solarsystem/planets/jupiter/jup310.asset
-index c15f6d9..1f8ddaf 100755
---- a/data/assets/scene/solarsystem/planets/jupiter/jup310.asset
-+++ b/data/assets/scene/solarsystem/planets/jupiter/jup310.asset
-@@ -1,8 +1,8 @@
--local Kernels = asset.syncedResource({
--    Name = "Jupiter Spice Kernels (jup310)",
--    Type = "TorrentSynchronization",
--    Identifier = "jup310",
--    Magnet = "magnet:?xt=urn:btih:E8B7D7E136DE1C6249158B254BFC8B9ECE2A0539&dn=jup310.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
--})
-+-- local Kernels = asset.syncedResource({
-+--     Name = "Jupiter Spice Kernels (jup310)",
-+--     Type = "TorrentSynchronization",
-+--     Identifier = "jup310",
-+--     Magnet = "magnet:?xt=urn:btih:E8B7D7E136DE1C6249158B254BFC8B9ECE2A0539&dn=jup310.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
-+-- })
- 
--asset.export("Kernels", Kernels .. '/jup310.bsp')
-+-- asset.export("Kernels", Kernels .. '/jup310.bsp')
-diff --git a/data/assets/scene/solarsystem/planets/mars/mar097.asset b/data/assets/scene/solarsystem/planets/mars/mar097.asset
-index e77d67d..8d738a6 100755
---- a/data/assets/scene/solarsystem/planets/mars/mar097.asset
-+++ b/data/assets/scene/solarsystem/planets/mars/mar097.asset
-@@ -1,8 +1,8 @@
--local Kernels = asset.syncedResource({
--    Name = "Mars Spice Kernels",
--    Type = "TorrentSynchronization",
--    Identifier = "mat097",
--    Magnet = "magnet:?xt=urn:btih:308F326B9AF864294D73042FBBED33B17291E27E&dn=mar097.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
--})
-+-- local Kernels = asset.syncedResource({
-+--     Name = "Mars Spice Kernels",
-+--     Type = "TorrentSynchronization",
-+--     Identifier = "mat097",
-+--     Magnet = "magnet:?xt=urn:btih:308F326B9AF864294D73042FBBED33B17291E27E&dn=mar097.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
-+-- })
- 
--asset.export("Kernels", Kernels .. '/mar097.bsp')
-+-- asset.export("Kernels", Kernels .. '/mar097.bsp')
-diff --git a/data/assets/scene/solarsystem/planets/neptune/nep081.asset b/data/assets/scene/solarsystem/planets/neptune/nep081.asset
-index e9c49ce..cfb5fac 100755
---- a/data/assets/scene/solarsystem/planets/neptune/nep081.asset
-+++ b/data/assets/scene/solarsystem/planets/neptune/nep081.asset
-@@ -1,8 +1,8 @@
--local Kernels = asset.syncedResource({
--    Name = "Neptune Spice Kernels (nep081)",
--    Type = "TorrentSynchronization",
--    Identifier = "nep081",
--    Magnet = "magnet:?xt=urn:btih:A6079CF8D4BF3B6BB38F4F9F633CB7724FF91693&dn=nep081.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
--})
-+-- local Kernels = asset.syncedResource({
-+--     Name = "Neptune Spice Kernels (nep081)",
-+--     Type = "TorrentSynchronization",
-+--     Identifier = "nep081",
-+--     Magnet = "magnet:?xt=urn:btih:A6079CF8D4BF3B6BB38F4F9F633CB7724FF91693&dn=nep081.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
-+-- })
- 
--asset.export("Kernels", Kernels .. '/nep081.bsp')
-+-- asset.export("Kernels", Kernels .. '/nep081.bsp')
-diff --git a/data/assets/scene/solarsystem/planets/saturn/sat375.asset b/data/assets/scene/solarsystem/planets/saturn/sat375.asset
-index a55f2ed..f904b3c 100755
---- a/data/assets/scene/solarsystem/planets/saturn/sat375.asset
-+++ b/data/assets/scene/solarsystem/planets/saturn/sat375.asset
-@@ -1,8 +1,8 @@
--local Kernels = asset.syncedResource({
--    Name = "Saturn Spice Kernels (sat375)",
--    Type = "TorrentSynchronization",
--    Identifier = "sat375",
--    Magnet = "magnet:?xt=urn:btih:79083d2069df389e65d7688bb326c7aaf1953845&dn=sat375.bsp"
--})
-+-- local Kernels = asset.syncedResource({
-+--     Name = "Saturn Spice Kernels (sat375)",
-+--     Type = "TorrentSynchronization",
-+--     Identifier = "sat375",
-+--     Magnet = "magnet:?xt=urn:btih:79083d2069df389e65d7688bb326c7aaf1953845&dn=sat375.bsp"
-+-- })
- 
--asset.export("Kernels", Kernels .. '/sat375.bsp')
-+-- asset.export("Kernels", Kernels .. '/sat375.bsp')
-diff --git a/data/assets/scene/solarsystem/planets/uranus/ura111.asset b/data/assets/scene/solarsystem/planets/uranus/ura111.asset
-index 665d059..8f95f34 100755
---- a/data/assets/scene/solarsystem/planets/uranus/ura111.asset
-+++ b/data/assets/scene/solarsystem/planets/uranus/ura111.asset
-@@ -1,8 +1,8 @@
--local Kernels = asset.syncedResource({
--    Name = "Uranus Spice Kernels (ura111)",
--    Type = "TorrentSynchronization",
--    Identifier = "ura111",
--    Magnet = "magnet:?xt=urn:btih:26C4903D1A12AE439480F31B45BAEB5781D2B305&dn=ura111.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
--})
-+-- local Kernels = asset.syncedResource({
-+--     Name = "Uranus Spice Kernels (ura111)",
-+--     Type = "TorrentSynchronization",
-+--     Identifier = "ura111",
-+--     Magnet = "magnet:?xt=urn:btih:26C4903D1A12AE439480F31B45BAEB5781D2B305&dn=ura111.bsp&tr=udp%3a%2f%2ftracker.openbittorrent.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.publicbt.com%3a80%2fannounce&tr=udp%3a%2f%2ftracker.ccc.de%3a80%2fannounce"
-+-- })
- 
--asset.export("Kernels", Kernels .. '/ura111.bsp')
-+-- asset.export("Kernels", Kernels .. '/ura111.bsp')
diff --git a/pkgs/applications/science/astronomy/openspace/config.patch b/pkgs/applications/science/astronomy/openspace/config.patch
deleted file mode 100644
index 826edea09071..000000000000
--- a/pkgs/applications/science/astronomy/openspace/config.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git a/openspace.cfg b/openspace.cfg
-index c86830b..e7f89d9 100755
---- a/openspace.cfg
-+++ b/openspace.cfg
-@@ -2,18 +2,21 @@
- -- require('scripts/configuration_helper.lua')
- -- which defines helper functions useful to customize the configuration
- 
-+userdir = os.getenv("HOME") .. "/.openspace/"
-+os.execute("mkdir -p " .. userdir)
-+
- return {
-     -- Determines which SGCT configuration file is loaded, that is, if there rendering
-     -- occurs in a single window, a fisheye projection, or a dome cluster system
- 
-     -- A regular 1280x720 window
--    SGCTConfig = sgct.config.single{},
-+    -- SGCTConfig = sgct.config.single{},
- 
-     -- A regular 1920x1080 window
-     -- SGCTConfig = sgct.config.single{1920, 1080},
-     
-     -- A windowed 1920x1080 fullscreen
--    -- SGCTConfig = sgct.config.single{1920, 1080, border=false, windowPos={0,0}, shared=true, name="WV_OBS_SPOUT1"},
-+    SGCTConfig = sgct.config.single{1920, 1080, border=false, windowPos={0,0}, shared=true, name="WV_OBS_SPOUT1"},
- 
-     -- A 1k fisheye rendering
-     -- SGCTConfig = sgct.config.fisheye{1024, 1024},
-@@ -53,15 +56,15 @@ return {
-         TASKS = "${DATA}/tasks",
-         WEB = "${DATA}/web",
- 
--        CACHE = "${BASE}/cache",
-+        CACHE  = userdir .. "cache",
-         CONFIG = "${BASE}/config",
--        DOCUMENTATION = "${BASE}/documentation",
--        LOGS = "${BASE}/logs",
-+        DOCUMENTATION = userdir .. "documentation",
-+        LOGS    = userdir .. "logs",
-         MODULES = "${BASE}/modules",
-         SCRIPTS = "${BASE}/scripts",
-         SHADERS = "${BASE}/shaders",
--        SYNC = "${BASE}/sync",
--        TESTDIR = "${BASE}/tests"
-+        SYNC    = userdir .. "sync",
-+        TESTDIR = userdir .. "tests"
-     },
-     Fonts = {
-         Mono = "${FONTS}/Bitstream-Vera-Sans-Mono/VeraMono.ttf",
diff --git a/pkgs/applications/science/astronomy/openspace/constexpr.patch b/pkgs/applications/science/astronomy/openspace/constexpr.patch
deleted file mode 100644
index d9fc91d7c277..000000000000
--- a/pkgs/applications/science/astronomy/openspace/constexpr.patch
+++ /dev/null
@@ -1,91 +0,0 @@
-diff --git a/include/openspace/util/distanceconversion.h b/include/openspace/util/distanceconversion.h
-index 80a3a96..7059752 100755
---- a/include/openspace/util/distanceconversion.h
-+++ b/include/openspace/util/distanceconversion.h
-@@ -159,24 +159,34 @@ constexpr const char* nameForDistanceUnit(DistanceUnit unit, bool pluralForm = f
- }
- 
- constexpr DistanceUnit distanceUnitFromString(const char* unitName) {
-+    int result = -1;
-+  
-     int i = 0;
-     for (const char* val : DistanceUnitNamesSingular) {
-         if (ghoul::equal(unitName, val)) {
--            return static_cast<DistanceUnit>(i);
-+            result = i;
-+            break;
-         }
-         ++i;
-     }
- 
--    i = 0;
--    for (const char* val : DistanceUnitNamesPlural) {
--        if (ghoul::equal(unitName, val)) {
--            return static_cast<DistanceUnit>(i);
-+    if (result == -1) {
-+        i = 0;
-+        for (const char* val : DistanceUnitNamesPlural) {
-+            if (ghoul::equal(unitName, val)) {
-+                result = i;
-+                break;
-+            }
-+            ++i;
-         }
--        ++i;
-     }
- 
--    ghoul_assert(false, "Unit name is not a valid name");
--    throw ghoul::MissingCaseException();
-+    if (result != -1)
-+        return static_cast<DistanceUnit>(result);
-+    else {
-+        ghoul_assert(false, "Unit name is not a valid name");
-+        throw ghoul::MissingCaseException();
-+    }
- }
- 
- 
-diff --git a/include/openspace/util/timeconversion.h b/include/openspace/util/timeconversion.h
-index a36c92a..699bca9 100755
---- a/include/openspace/util/timeconversion.h
-+++ b/include/openspace/util/timeconversion.h
-@@ -142,23 +142,32 @@ constexpr const char* nameForTimeUnit(TimeUnit unit, bool pluralForm = false) {
- }
- 
- constexpr TimeUnit timeUnitFromString(const char* unitName) {
-+    int result = -1;
-+    
-     int i = 0;
-     for (const char* val : TimeUnitNamesSingular) {
-         if (ghoul::equal(unitName, val)) {
--            return static_cast<TimeUnit>(i);
-+            result = i;
-+            break;
-         }
-         ++i;
-     }
- 
--    i = 0;
--    for (const char* val : TimeUnitNamesPlural) {
--        if (ghoul::equal(unitName, val)) {
--            return static_cast<TimeUnit>(i);
-+    if (result == -1) {
-+        i = 0;
-+        for (const char* val : TimeUnitNamesPlural) {
-+            if (ghoul::equal(unitName, val)) {
-+                result = i;
-+                break;
-+            }
-+            ++i;
-         }
--        ++i;
-     }
- 
--    throw ghoul::MissingCaseException();
-+    if (result != -1)
-+        return static_cast<TimeUnit>(result);
-+    else
-+        throw ghoul::MissingCaseException();
- }
- 
- std::pair<double, std::string> simplifyTime(double seconds,
diff --git a/pkgs/applications/science/astronomy/openspace/default.nix b/pkgs/applications/science/astronomy/openspace/default.nix
index ee3a71cf1813..ca14ea120865 100644
--- a/pkgs/applications/science/astronomy/openspace/default.nix
+++ b/pkgs/applications/science/astronomy/openspace/default.nix
@@ -1,89 +1,110 @@
-{ stdenv, fetchFromGitHub, fetchurl, makeWrapper, cmake
-, curl, boost, gdal, glew, soil
-, libX11, libXi, libXxf86vm, libXcursor, libXrandr, libXinerama }:
+{ stdenvNoCC, gcc8Stdenv, coreutils, writers, fetchFromGitHub, cmake, pkg-config
+, boost, glib, pcre, libpng, bzip2, minizip, curl, gdal
+, glew, vulkan-loader, freeimage, libdevil, harfbuzz
+, libX11, libXxf86vm, libXext, libXi, libXcursor, libXrandr, libXinerama
+, nodejs-8_x }:
 
-stdenv.mkDerivation rec {
-  version = "0.11.1";
-  name    = "openspace-${version}";
+stdenvNoCC.mkDerivation rec {
+  name = "openspace-${version}";
+  version = "0.14.0";
   
-  src = fetchFromGitHub {
-    owner  = "OpenSpace";
-    repo   = "OpenSpace";
-    rev    = "a65eea61a1b8807ce3d69e9925e75f8e3dfb085d";
-    sha256 = "0msqixf30r0d41xmfmzkdfw6w9jkx2ph5clq8xiwrg1jc3z9q7nv";
-    fetchSubmodules = true;
-  };
-  
-  buildInputs = [
-    makeWrapper cmake
-    curl boost gdal glew soil
-    libX11 libXi libXxf86vm libXcursor libXrandr libXinerama
-  ];
-      
-  glmPlatformH = fetchurl {
-    url    = "https://raw.githubusercontent.com/g-truc/glm/dd48b56e44d699a022c69155c8672caacafd9e8a/glm/simd/platform.h";
-    sha256 = "0y91hlbgn5va7ijg5mz823gqkq9hqxl00lwmdwnf8q2g086rplzw";
-  };
-  
-  # See <https://github.com/g-truc/glm/issues/726>
-  prePatch = ''
-    cp ${glmPlatformH} ext/sgct/include/glm/simd/platform.h
-    cp ${glmPlatformH} ext/ghoul/ext/glm/glm/simd/platform.h
-  '';
-  
-  patches = [
-    # See <https://github.com/opensgct/sgct/issues/13>
-    ./vrpn.patch
+  raw = gcc8Stdenv.mkDerivation {
+    name = "openspace-raw-${version}";
     
-    ./constexpr.patch
-    ./config.patch
-
-    # WARNING: This patch disables some slow torrents in a very dirty way.
-    ./assets.patch 
-  ];
-  
-  bundle = "$out/usr/share/openspace";
+    src = fetchFromGitHub {
+      owner  = "OpenSpace";
+      repo   = "OpenSpace";
+      rev    = "cdeaae5068444f09129c703c40c9733a7d47e7d1";
+      sha256 = "1l8fc221kqgywrsd27pzzvhxszzx7jk6hvm07jm0y4qv3n76ydhn";
+      fetchSubmodules = true;
+    };
+    
+    buildInputs = [
+      cmake pkg-config
+      boost glib pcre libpng bzip2 minizip curl gdal
+      glew vulkan-loader freeimage libdevil harfbuzz
+      libX11 libXxf86vm libXext libXi libXcursor libXrandr libXinerama
+    ];
+    
+    patches = [ ./glext.patch ];
+    
+    preConfigure = ''
+      mkdir modules/webgui/ext
+      ln -s ${nodejs-8_x} modules/webgui/ext/nodejs
+    '';
+    
+    cmakeFlags = [ "-DOpenGL_GL_PREFERENCE=GLVND" ];
+    
+    installPhase = ''
+      mkdir -p $out/lib
+      mv ext/spice/libSpice.so       $out/lib
+      mv ext/ghoul/ext/lua/libLua.so $out/lib
+      mv ../openspace.cfg $out
+      mv ../bin     $out
+      mv ../config  $out
+      mv ../data    $out
+      mv ../modules $out
+      mv ../scripts $out
+      mv ../shaders $out
+    '';
+    
+    inherit meta;
+  };
   
-  preConfigure = ''
-    cmakeFlagsArray=(
-      $cmakeFlagsArray
-      "-DCMAKE_BUILD_TYPE="
-      "-DCMAKE_INSTALL_PREFIX=${bundle}"
-    )
-  '';
+  phases = [ "installPhase" ];
   
-  preInstall = ''
+  installPhase = ''
+    icons=$out/share/icons/hicolor/128x128/apps
     mkdir -p $out/bin
-    mkdir -p ${bundle}
-  '';
-  
-  postInstall = ''
-    cp ext/spice/libSpice.so       ${bundle}/lib
-    cp ext/ghoul/ext/lua/libLua.so ${bundle}/lib
+    mkdir -p $out/share/applications
+    mkdir -p $icons
+    
+    ln -s ${raw}/data/openspace-icon.png $icons/openspace.png
+    cp ${./openspace.desktop} $out/share/applications/openspace.desktop
+    ln -s ${raw} $out/share/openspace
+    
+    cp ${wrapper} $out/bin/OpenSpace
   '';
-  
-  postFixup = ''
-    for bin in ${bundle}/bin/*
-    do
-      rpath=$(patchelf --print-rpath $bin)
-      patchelf --set-rpath $rpath:${bundle}/lib $bin
-      
-      name=$(basename $bin)
-      makeWrapper $bin $out/bin/$name --run "cd ${bundle}"
-    done
+  wrapper = writers.writeBash "openspace-wrapper-${version}.sh" ''
+    PATH=${coreutils}/bin:$PATH
+    function update {
+      [[ ( ! -e $2 ) || ( -L $2 ) ]] && ln -snf $1 $2
+    }
+    base=$HOME/.openspace
+    mkdir -p $base
+    
+    update ${raw}/config  $base/config
+    update ${raw}/data    $base/data
+    update ${raw}/modules $base/modules
+    update ${raw}/scripts $base/scripts
+    update ${raw}/shaders $base/shaders
+    
+    if [[ -e $base/openspace.cfg ]]
+    then
+    args=(--file $base/openspace.cfg)
+    
+    else
+    cat > $base/default.cfg <<END
+    -- DO NOT EDIT THIS FILE: YOUR CHANGES WILL BE OVERWRITTEN
+    -- instead, please create ~/.openspace/openspace.cfg which will take precedence
+    
+    dofile("${raw}/openspace.cfg")
+    END
+    args=(--file $base/default.cfg)
+    fi
+    
+    exec ${raw}/bin/OpenSpace "$@" "''${args[@]}"
   '';
   
-  meta = {
-    description     = "Open-source astrovisualization project";
+  meta = with stdenvNoCC.lib; {
+    description = "Open source astrovisualization project";
     longDescription = ''
       OpenSpace is open source interactive data visualization software
       designed to visualize the entire known universe and portray our
       ongoing efforts to investigate the cosmos.
-
-      WARNING: This build is not very usable for now.
     '';
     homepage  = https://www.openspaceproject.com/;
-    license   = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.linux;
-  };
+    license   = licenses.mit;
+    platforms = platforms.linux;
+  };  
 }
diff --git a/pkgs/applications/science/astronomy/openspace/glext.patch b/pkgs/applications/science/astronomy/openspace/glext.patch
new file mode 100644
index 000000000000..0e6c97e5df3d
--- /dev/null
+++ b/pkgs/applications/science/astronomy/openspace/glext.patch
@@ -0,0 +1,36 @@
+diff --git a/apps/OpenSpace/ext/sgct/include/sgct/ogl_headers.h b/apps/OpenSpace/ext/sgct/include/sgct/ogl_headers.h
+index 3c89705..8bcb80b 100644
+--- a/apps/OpenSpace/ext/sgct/include/sgct/ogl_headers.h
++++ b/apps/OpenSpace/ext/sgct/include/sgct/ogl_headers.h
+@@ -51,7 +51,6 @@ For conditions of distribution and use, see copyright notice in sgct.h
+         */
+         //#include <GL/glxew.h>
+     #else  //linux
+-        #include <GL/glext.h>
+         #include <GL/glxew.h>
+     #endif
+ 
+diff --git a/apps/OpenSpace/ext/sgct/src/deps/glfw/include/GLFW/glfw3.h b/apps/OpenSpace/ext/sgct/src/deps/glfw/include/GLFW/glfw3.h
+index 4117ac7..e32f54f 100644
+--- a/apps/OpenSpace/ext/sgct/src/deps/glfw/include/GLFW/glfw3.h
++++ b/apps/OpenSpace/ext/sgct/src/deps/glfw/include/GLFW/glfw3.h
+@@ -201,7 +201,6 @@ extern "C" {
+ 
+   #include <GL/gl.h>
+   #if defined(GLFW_INCLUDE_GLEXT)
+-   #include <GL/glext.h>
+   #endif
+   #if defined(GLFW_INCLUDE_GLU)
+    #include <GL/glu.h>
+diff --git a/apps/OpenSpace/ext/sgct/src/sgct/Statistics.cpp b/apps/OpenSpace/ext/sgct/src/sgct/Statistics.cpp
+index 7d43eb6..a8c66e2 100644
+--- a/apps/OpenSpace/ext/sgct/src/sgct/Statistics.cpp
++++ b/apps/OpenSpace/ext/sgct/src/sgct/Statistics.cpp
+@@ -9,7 +9,6 @@ For conditions of distribution and use, see copyright notice in sgct.h
+ #if __WIN32__
+ #include <GL/wglew.h>
+ #elif __LINUX__
+-#include <GL/glext.h>
+ #else
+ #include <OpenGL/glext.h>
+ #endif
diff --git a/pkgs/applications/science/astronomy/openspace/openspace.desktop b/pkgs/applications/science/astronomy/openspace/openspace.desktop
new file mode 100644
index 000000000000..1d5d31a3d7be
--- /dev/null
+++ b/pkgs/applications/science/astronomy/openspace/openspace.desktop
@@ -0,0 +1,14 @@
+[Desktop Entry]
+Type=Application
+Exec=OpenSpace
+Name=OpenSpace
+Comment=Open source astrovisualization project
+Icon=openspace
+Categories=Science;
+StartupWMClass=SGCT
+Terminal=false
+
+Actions=Optirun;
+[Desktop Action Optirun]
+Exec=optirun OpenSpace
+Name=Launch with optirun (Nvidia Optimus)
diff --git a/pkgs/applications/science/astronomy/openspace/vrpn.patch b/pkgs/applications/science/astronomy/openspace/vrpn.patch
deleted file mode 100644
index 9386d0257b7f..000000000000
--- a/pkgs/applications/science/astronomy/openspace/vrpn.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/ext/sgct/src/deps/vrpn/vrpn_Connection.C b/ext/sgct/src/deps/vrpn/vrpn_Connection.C
-index d6ffdc5..f90a2b2 100755
---- a/ext/sgct/src/deps/vrpn/vrpn_Connection.C
-+++ b/ext/sgct/src/deps/vrpn/vrpn_Connection.C
-@@ -2489,7 +2489,7 @@ static int vrpn_start_server(const char *machine, char *server_name, char *args,
- #if defined(sparc) || defined(FreeBSD) || defined(_AIX) || defined(__ANDROID__)
-             int status; // doesn't exist on sparc_solaris or FreeBSD
- #else
--            union wait status;
-+            int status;
- #endif
- 
-             /* Check to see if they called back yet. */
