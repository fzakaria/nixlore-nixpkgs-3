From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] treewide: fix passAsFile occurences
Date: Sun, 27 Oct 2019 10:50:11 +0000
Message-ID: <72074.patch.4e944c591dcd@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/4e944c591dcd6c1de6ed877ef7941bdd66e24911
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix     | 20 +++++++----------
 pkgs/development/haskell-modules/hoogle.nix |  6 ++++--
 pkgs/development/tools/jq/default.nix       | 24 +++++++++++++--------
 pkgs/misc/uboot/default.nix                 |  4 +---
 pkgs/stdenv/generic/setup.sh                |  4 ----
 pkgs/top-level/stage.nix                    | 11 ++++++----
 6 files changed, 35 insertions(+), 34 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 7a0dc2f2fc5b..47b6ff78d3e6 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -2,10 +2,12 @@
 
 let
 
-  runCommand' = runLocal: stdenv: name: env: buildCommand:
+  runCommand' = runLocal: stdenv: name: env: buildScript:
     stdenv.mkDerivation ({
-      inherit name buildCommand;
-      passAsFile = [ "buildCommand" ];
+      inherit name buildScript;
+      buildCommand = ''
+        source <(${jq}/bin/jq -r <.attrs.json '.buildScript')
+      '';
     }
     // (lib.optionalAttrs runLocal {
           preferLocalBuild = true;
@@ -80,7 +82,6 @@ rec {
     }:
     runCommand name
       { inherit text executable;
-        passAsFile = [ "text" ];
         # Pointless to do this on a remote machine.
         preferLocalBuild = true;
         allowSubstitutes = false;
@@ -89,11 +90,7 @@ rec {
         n=$out${destination}
         mkdir -p "$(dirname "$n")"
 
-        if [ -e "$textPath" ]; then
-          mv "$textPath" "$n"
-        else
-          echo -n "$text" > "$n"
-        fi
+        cp <(${jq}/bin/jq -r <.attrs.json '.text') $n
 
         ${checkPhase}
 
@@ -221,7 +218,6 @@ rec {
     {
       inherit name code;
       executable = true;
-      passAsFile = ["code"];
       # Pointless to do this on a remote machine.
       preferLocalBuild = true;
       allowSubstitutes = false;
@@ -229,7 +225,7 @@ rec {
     ''
     n=$out/bin/$name
     mkdir -p "$(dirname "$n")"
-    mv "$codePath" code.c
+    cp <(${jq}/bin/jq -r <.attrs.json '.code') code.c
     $CC -x c code.c -o "$n"
     '';
 
@@ -292,7 +288,7 @@ rec {
     in runCommand name args
       ''
         mkdir -p $out
-        while IFS= read -r -d $'\0' path; do
+        while IFS= read -r path; do
           ${lndir}/bin/lndir -silent $path $out
         done < <(${jq}/bin/jq -r <.attrs.json '.paths[]')
         ${postBuild}
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index 0f620d46cccd..336d2da5f6bb 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -60,9 +60,11 @@ buildPackages.stdenv.mkDerivation {
 
   inherit docPackages;
 
-  passAsFile = ["buildCommand"];
-
   buildCommand = ''
+    source <(${buildPackages.jq}/bin/jq -r <.attrs.json '.buildScript')
+  '';
+
+  buildScript = ''
     ${lib.optionalString (packages != [] -> docPackages == [])
        ("echo WARNING: localHoogle package list empty, even though"
        + " the following were specified: "
diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 8605ef398a1c..879d37ec9b7d 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, oniguruma }:
+{ stdenv, fetchurl, oniguruma, minimal ? false }:
 
 stdenv.mkDerivation rec {
   pname = "jq";
@@ -9,21 +9,27 @@ stdenv.mkDerivation rec {
     sha256="0wmapfskhzfwranf6515nzmm84r7kwljgfs7dg6bjgxakbicis2x";
   };
 
-  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
+  outputs = if minimal then [ "out" ] else [ "bin" "doc" "man" "dev" "lib" "out" ];
 
-  buildInputs = [ oniguruma ];
+  buildInputs = stdenv.lib.optional (!minimal) oniguruma;
 
   configureFlags =
-    [
-    "--bindir=\${bin}/bin"
-    "--sbindir=\${bin}/bin"
-    "--datadir=\${doc}/share"
-    "--mandir=\${man}/share/man"
+    if minimal then [ "--with-oniguruma=no" "--enable-all-static" ]
+    else [
+      "--bindir=\${bin}/bin"
+      "--sbindir=\${bin}/bin"
+      "--datadir=\${doc}/share"
+      "--mandir=\${man}/share/man"
     ]
     # jq is linked to libjq:
     ++ stdenv.lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
 
-  doInstallCheck = true;
+  preFixup = stdenv.lib.optionalString minimal ''
+    rm -r .libs $out/{include,share}
+    patchelf --shrink-rpath $out/bin/jq
+  '';
+
+  doInstallCheck = !minimal;
   installCheckTarget = "check";
 
   postInstallCheck = ''
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 29dfb6558a9f..e30a8c9222b6 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -53,14 +53,12 @@ let
       "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
     ] ++ extraMakeFlags;
 
-    passAsFile = [ "extraConfig" ];
-
     configurePhase = ''
       runHook preConfigure
 
       make ${defconfig}
 
-      cat $extraConfigPath >> .config
+      cat <(${buildPackages.jq}/bin/jq -r <.attrs.json .extraConfig) >> .config
 
       runHook postConfigure
     '';
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 703e48a42814..5195f110401d 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1258,10 +1258,6 @@ showPhaseHeader() {
 
 
 genericBuild() {
-    if [ -f "${buildCommandPath:-}" ]; then
-        source "$buildCommandPath"
-        return
-    fi
     if [ -n "${buildCommand:-}" ]; then
         eval "$buildCommand"
         return
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 792ff16558eb..f4053fbf6736 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -70,10 +70,13 @@ let
     };
 
   trivialBuilders = self: super:
-    import ../build-support/trivial-builders.nix {
-      inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.pkgsBuildHost.xorg) lndir;
-      inherit (self) runtimeShell; inherit (self.pkgsBuildHost) jq;
-    };
+    let
+      jq = self.pkgsBuildHost.jq.override { minimal = true; };
+    in
+      import ../build-support/trivial-builders.nix {
+        inherit lib; inherit (self) stdenv stdenvNoCC; inherit (self.pkgsBuildHost.xorg) lndir;
+        inherit (self) runtimeShell; inherit jq;
+      };
 
   stdenvBootstappingAndPlatforms = self: super: let
     withFallback = thisPkgs:
