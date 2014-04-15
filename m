From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] Added a fixed time using libfaketime to stdenv.
Date: Tue, 15 Apr 2014 14:02:19 +0000
Message-ID: <2281.patch.31e433be2858@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/31e433be2858e6cb6d78d072df91d8555d63e222
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfaketime/default.nix         |  36 ++++++++++++++++++
 .../libfaketime/libfaketime-v0.9.5.tar.gz     | Bin 0 -> 45898 bytes
 pkgs/stdenv/generic/builder.sh                |   1 +
 pkgs/stdenv/generic/default.nix               |  13 ++++---
 pkgs/stdenv/generic/setup.sh                  |  27 ++++++++-----
 pkgs/stdenv/linux/default.nix                 |   5 ++-
 pkgs/top-level/all-packages.nix               |   2 +
 7 files changed, 69 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/development/libraries/libfaketime/default.nix
 create mode 100644 pkgs/development/libraries/libfaketime/libfaketime-v0.9.5.tar.gz

diff --git a/pkgs/development/libraries/libfaketime/default.nix b/pkgs/development/libraries/libfaketime/default.nix
new file mode 100644
index 000000000000..44a849f9d641
--- /dev/null
+++ b/pkgs/development/libraries/libfaketime/default.nix
@@ -0,0 +1,36 @@
+{stdenv, fetchurl }:
+
+stdenv.mkDerivation rec
+{
+  version = "0.9.5";
+  name = "libfaketime-${version}";
+
+#  src = fetchgit {
+#    url = "https://github.com/wolfcw/libfaketime.git";
+#    rev = "4c23ee273006e72a26dcbba62317ab05645e892d";
+#    sha256 = "efa231e0091e8c7785385149dc97b2d8dc24aba65f4b0974b8ed7f62b7596ad3";
+#  };
+
+#  Need http-only storing facility, like tarballs.nixos.org
+#  src = fetchurl {
+#    url = http://github.com/wolfcw/libfaketime/archive/v0.9.5.tar.gz;
+#    sha256 = "efa231e0091e8c7785385149dc97b2d8dc24aba65f4b0974b8ed7f62b7596ad3";
+#  };
+
+  src = ./libfaketime-v0.9.5.tar.gz;
+
+#  buildInputs = [ ];
+
+  preBuild = ''
+    makeFlags="PREFIX=$out LIBDIRNAME=/lib"
+    '';
+
+  meta =
+  {
+    homepage = "https://github.com/wolfcw/libfaketime";
+    description = "libfaketime modifies the system time for a single application";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/libfaketime/libfaketime-v0.9.5.tar.gz b/pkgs/development/libraries/libfaketime/libfaketime-v0.9.5.tar.gz
new file mode 100644
index 0000000000000000000000000000000000000000..f07a19379a48cc4c6c60f35df8c4b83d86f7a730
GIT binary patch
literal 45898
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

literal 0
HcmV?d00001

diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
index 60360e7b8256..e1a8dc152a05 100644
--- a/pkgs/stdenv/generic/builder.sh
+++ b/pkgs/stdenv/generic/builder.sh
@@ -13,6 +13,7 @@ sed -e "s^@initialPath@^$initialPath^g" \
     -e "s^@gcc@^$gcc^g" \
     -e "s^@shell@^$shell^g" \
     -e "s^@needsPax@^$needsPax^g" \
+    -e "s^@libfaketime@^$libfaketime^g" \
     < $out/setup > $out/setup.tmp
 mv $out/setup.tmp $out/setup
 
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 11731c1c1c10..6289189ed52e 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -1,7 +1,7 @@
 let lib = import ../../../lib; in lib.makeOverridable (
 
 { system, name ? "stdenv", preHook ? "", initialPath, gcc, shell
-, extraAttrs ? {}, overrides ? (pkgs: {}), config
+, libfaketime, extraAttrs ? {}, overrides ? (pkgs: {}), config
 
 , # The `fetchurl' to use for downloading curl and its dependencies
   # (see all-packages.nix).
@@ -58,12 +58,13 @@ let
 
       setup = setupScript;
 
-      inherit preHook initialPath gcc shell;
+      inherit preHook initialPath gcc shell libfaketime;
 
       # Whether we should run paxctl to pax-mark binaries
       needsPax = result.isLinux && !skipPaxMarking;
 
       propagatedUserEnvPkgs = [gcc] ++
+        lib.optionals (libfaketime != null) [libfaketime] ++
         lib.filter lib.isDerivation initialPath;
     }
 
@@ -115,12 +116,14 @@ let
               __ignoreNulls = true;
 
               # Inputs built by the cross compiler.
-              buildInputs = lib.optionals (crossConfig != null) (buildInputs ++ extraBuildInputs);
+              buildInputs = lib.optionals (crossConfig != null) (buildInputs ++ extraBuildInputs) ++
+                lib.optionals (libfaketime != null) [libfaketime];
               propagatedBuildInputs = lib.optionals (crossConfig != null) propagatedBuildInputs;
               # Inputs built by the usual native compiler.
-              nativeBuildInputs = nativeBuildInputs ++ lib.optionals (crossConfig == null) (buildInputs ++ extraBuildInputs);
+              nativeBuildInputs = nativeBuildInputs ++ lib.optionals (crossConfig == null) (buildInputs ++ extraBuildInputs) ++ lib.optionals (libfaketime != null) [libfaketime];
               propagatedNativeBuildInputs = propagatedNativeBuildInputs ++
-                lib.optionals (crossConfig == null) propagatedBuildInputs;
+                lib.optionals (crossConfig == null) propagatedBuildInputs ++
+                lib.optionals (libfaketime != null) [libfaketime];
           }))) (
           {
             # The meta attribute is passed in the resulting attribute set,
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index c3b9033b49a6..58263e39e0b1 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -100,6 +100,14 @@ if [ "$NIX_DEBUG" = 1 ]; then
     echo "initial path: $PATH"
 fi
 
+# By setting useFakeTime, the time can be overridden.
+# The following example sets the time to 1 for gcc and date
+# FAKETIME="1970-01-01\ 00:00:01"
+# FAKETIME_ONLY_CMDS="gcc,date"
+if [ "$NIX_ENFORCE_PURITY" = "1" -a -n "@libfaketime@" -a
+     -n "$useFakeTime" ]; then
+    makePreloads=(${makePreloads[@]} LD_PRELOAD=@libfaketime@/lib/libfaketime.so.1)
+fi
 
 # Execute the pre-hook.
 export SHELL=@shell@
@@ -632,10 +640,10 @@ buildPhase() {
     makeFlags="SHELL=$SHELL $makeFlags"
 
     echo "make flags: $makeFlags ${makeFlagsArray[@]} $buildFlags ${buildFlagsArray[@]}"
-    make ${makefile:+-f $makefile} \
+    eval $(echo "${makePreloads[@]}") 'make ${makefile:+-f $makefile} \
         ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}} \
         $makeFlags "${makeFlagsArray[@]}" \
-        $buildFlags "${buildFlagsArray[@]}"
+        $buildFlags "${buildFlagsArray[@]}"'
 
     runHook postBuild
 }
@@ -645,10 +653,10 @@ checkPhase() {
     runHook preCheck
 
     echo "check flags: $makeFlags ${makeFlagsArray[@]} $checkFlags ${checkFlagsArray[@]}"
-    make ${makefile:+-f $makefile} \
+    eval $(echo "${makePreloads[@]}") 'make ${makefile:+-f $makefile} \
         ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}} \
         $makeFlags "${makeFlagsArray[@]}" \
-        ${checkFlags:-VERBOSE=y} "${checkFlagsArray[@]}" ${checkTarget:-check}
+        ${checkFlags:-VERBOSE=y} "${checkFlagsArray[@]}" ${checkTarget:-check}'
 
     runHook postCheck
 }
@@ -735,9 +743,9 @@ installPhase() {
 
     installTargets=${installTargets:-install}
     echo "install flags: $installTargets $makeFlags ${makeFlagsArray[@]} $installFlags ${installFlagsArray[@]}"
-    make ${makefile:+-f $makefile} $installTargets \
+    eval $(echo "${makePreloads[@]}") 'make ${makefile:+-f $makefile} $installTargets \
         $makeFlags "${makeFlagsArray[@]}" \
-        $installFlags "${installFlagsArray[@]}"
+        $installFlags "${installFlagsArray[@]}"'
 
     runHook postInstall
 }
@@ -840,10 +848,10 @@ installCheckPhase() {
     runHook preInstallCheck
 
     echo "installcheck flags: $makeFlags ${makeFlagsArray[@]} $installCheckFlags ${installCheckFlagsArray[@]}"
-    make ${makefile:+-f $makefile} \
+    eval $(echo "${makePreloads[@]}") 'make ${makefile:+-f $makefile} \
         ${enableParallelBuilding:+-j${NIX_BUILD_CORES} -l${NIX_BUILD_CORES}} \
         $makeFlags "${makeFlagsArray[@]}" \
-        $installCheckFlags "${installCheckFlagsArray[@]}" ${installCheckTarget:-installcheck}
+        $installCheckFlags "${installCheckFlagsArray[@]}" ${installCheckTarget:-installcheck}'
 
     runHook postInstallCheck
 }
@@ -853,7 +861,8 @@ distPhase() {
     runHook preDist
 
     echo "dist flags: $distFlags ${distFlagsArray[@]}"
-    make ${makefile:+-f $makefile} $distFlags "${distFlagsArray[@]}" ${distTarget:-dist}
+    eval $("${makePreloads[@]}") 'make ${makefile:+-f $makefile} $distFlags "${distFlagsArray[@]}" \
+        ${distTarget:-dist}'
 
     if [ "$dontCopyDist" != 1 ]; then
         mkdir -p "$out/tarballs"
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 4f2af41a610d..8ab7212caa39 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -93,6 +93,7 @@ rec {
       # Also, deterministic builds require a fresh binutils (strip).
       initialPath = [binutils] ++ [bootstrapTools] ++ extraPath;
       fetchurlBoot = fetchurl;
+      libfaketime = null;
       inherit gcc;
       # Having the proper 'platform' in all the stdenvs allows getting proper
       # linuxHeaders for example.
@@ -313,13 +314,15 @@ rec {
       shellPackage = stdenvLinuxBoot4Pkgs.bash;
     };
 
+    inherit (stdenvLinuxBoot4Pkgs) libfaketime;
+
     overrides = pkgs: {
       inherit gcc;
       inherit (stdenvLinuxBoot3Pkgs) glibc;
       inherit (stdenvLinuxBoot4Pkgs) binutils;
       inherit (stdenvLinuxBoot4Pkgs)
         gzip bzip2 xz bash coreutils diffutils findutils gawk
-        gnumake gnused gnutar gnugrep gnupatch patchelf
+        gnumake gnused gnutar gnugrep gnupatch libfaketime patchelf
         attr acl paxctl;
     };
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2d0f69132c4..ee93b6626bf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5291,6 +5291,8 @@ let
 
   libf2c = callPackage ../development/libraries/libf2c {};
 
+  libfaketime = callPackage ../development/libraries/libfaketime {};
+
   libfixposix = callPackage ../development/libraries/libfixposix {};
 
   libffcall = builderDefsPackage (import ../development/libraries/libffcall) {
