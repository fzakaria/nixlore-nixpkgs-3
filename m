From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: cap load average with NIX_MAX_CORES
Date: Thu, 23 Nov 2017 10:37:38 +0000
Message-ID: <31965.patch.be1b1f5a31c2@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965/commits/be1b1f5a31c2ceb92c1823678830e571bb67585a
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix                | 2 +-
 .../applications/networking/browsers/chromium/common.nix | 6 ++----
 .../version-management/git-and-tools/git/default.nix     | 2 +-
 pkgs/development/libraries/glibc/default.nix             | 2 +-
 pkgs/development/libraries/qtscriptgenerator/default.nix | 2 +-
 .../development/tools/build-managers/ninja/setup-hook.sh | 9 +++++----
 pkgs/stdenv/generic/setup.sh                             | 4 ++--
 pkgs/tools/X11/xsettingsd/default.nix                    | 2 +-
 8 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index 6d353344b07f..93eaa6d8f5d7 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     runHook preBuild
     mkdir -p "$out"
     scons \
-      -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES \
+      -j$NIX_BUILD_CORES -l$NIX_MAX_CORES \
       $sconsFlags "prefix=$out"
     runHook postBuild
   '';
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6b7e64bf8c0e..9f90615713f0 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -252,12 +252,10 @@ let
     buildPhase = let
       # Build paralelism: on Hydra the build was frequently running into memory
       # exhaustion, and even other users might be running into similar issues.
-      # -j is halved to avoid memory problems, and -l is slightly increased
-      # so that the build gets slight preference before others
-      # (it will often be on "critical path" and at risk of timing out)
+      # -j is halved to avoid memory problems.
       buildCommand = target: ''
         ninja -C "${buildPath}"  \
-          -j$(( ($NIX_BUILD_CORES+1) / 2 )) -l$(( $NIX_BUILD_CORES+1 )) \
+          -j$(( ($NIX_BUILD_CORES+1) / 2 )) -l$NIX_MAX_CORES \
           "${target}"
         (
           source chrome/installer/linux/common/installer.include
diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 3a2585433307..c6acb510c5de 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -188,7 +188,7 @@ stdenv.mkDerivation {
        '')
 
    + stdenv.lib.optionalString withManual ''# Install man pages and Info manual
-       make -j $NIX_BUILD_CORES -l $NIX_BUILD_CORES PERL_PATH="${perl}/bin/perl" cmd-list.made install install-info \
+       make -j$NIX_BUILD_CORES -l$NIX_MAX_CORES PERL_PATH="${perl}/bin/perl" cmd-list.made install install-info \
          -C Documentation ''
 
    + (if guiSupport then ''
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 976dbcde47ff..17ac97d86940 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -51,7 +51,7 @@ callPackage ./common.nix { inherit stdenv; } {
 
     postInstall = ''
       if test -n "$installLocales"; then
-          make -j''${NIX_BUILD_CORES:-1} -l''${NIX_BUILD_CORES:-1} localedata/install-locales
+          make -j''${NIX_BUILD_CORES:-1} -l''${NIX_MAX_CORES:-} localedata/install-locales
       fi
 
       test -f $out/etc/ld.so.cache && rm $out/etc/ld.so.cache
diff --git a/pkgs/development/libraries/qtscriptgenerator/default.nix b/pkgs/development/libraries/qtscriptgenerator/default.nix
index 040072cb463e..565df6c61a5d 100644
--- a/pkgs/development/libraries/qtscriptgenerator/default.nix
+++ b/pkgs/development/libraries/qtscriptgenerator/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
-    makeFlags="SHELL=$SHELL ''${enableParallelBuilding:+-j$NIX_BUILD_CORES -l$NIX_BUILD_CORES}"
+    makeFlags="SHELL=$SHELL ''${enableParallelBuilding:+-j$NIX_BUILD_CORES -l$NIX_MAX_CORES}"
     make $makeFlags -C generator
 
     # Set QTDIR, see https://code.google.com/archive/p/qtscriptgenerator/issues/38
diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
index d9ad74609316..1633e8974afc 100644
--- a/pkgs/development/tools/build-managers/ninja/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
@@ -12,10 +12,11 @@ ninjaBuildPhase() {
         fi
 
         # shellcheck disable=SC2086
-        local flagsArray=( \
-            -j"$buildCores" -l"$NIX_BUILD_CORES" \
-            $ninjaFlags "${ninjaFlagsArray[@]}" \
-            $buildFlags "${buildFlagsArray[@]}")
+        local flagsArray=(
+            -j"$buildCores" -l"$NIX_MAX_CORES"
+            $ninjaFlags "${ninjaFlagsArray[@]}"
+            $buildFlags "${buildFlagsArray[@]}"
+        )
 
         echoCmd 'build flags' "${flagsArray[@]}"
         ninja "${flagsArray[@]}"
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 2fb3801b3c75..609209f9504b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -829,7 +829,7 @@ buildPhase() {
         # Old bash empty array hack
         # shellcheck disable=SC2086
         local flagsArray=(
-            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
+            ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_MAX_CORES}}
             $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
             $buildFlags ${buildFlagsArray+"${buildFlagsArray[@]}"}
         )
@@ -849,7 +849,7 @@ checkPhase() {
     # Old bash empty array hack
     # shellcheck disable=SC2086
     local flagsArray=(
-        ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}}
+        ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_MAX_CORES}}
         $makeFlags ${makeFlagsArray+"${makeFlagsArray[@]}"}
         ${checkFlags:-VERBOSE=y} ${checkFlagsArray+"${checkFlagsArray[@]}"}
         ${checkTarget:-check}
diff --git a/pkgs/tools/X11/xsettingsd/default.nix b/pkgs/tools/X11/xsettingsd/default.nix
index 239b01e1345d..e960f69cafb0 100644
--- a/pkgs/tools/X11/xsettingsd/default.nix
+++ b/pkgs/tools/X11/xsettingsd/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     mkdir -p "$out"
     scons \
-      -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES \
+      -j$NIX_BUILD_CORES -l$NIX_MAX_CORES \
       "prefix=$out"
   '';
   
