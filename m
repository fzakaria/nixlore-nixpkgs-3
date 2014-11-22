From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] cran-packages: uses common variable names, doCheck and installFlags
Date: Sat, 22 Nov 2014 02:40:22 +0000
Message-ID: <5078.patch.e294a2556b44@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/e294a2556b441966dc15db9c5ebc52f308fb7884
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix   | 18 +++++++++---------
 pkgs/development/r-modules/generic-builder.nix | 12 ++++++++----
 .../r-modules/packages-to-skip-check.nix       |  6 ++++++
 .../r-modules/packages-to-skip-tests.nix       |  6 ------
 4 files changed, 23 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/r-modules/packages-to-skip-check.nix
 delete mode 100644 pkgs/development/r-modules/packages-to-skip-tests.nix

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
index c58242c9424d..c4a7c08c7122 100644
--- a/pkgs/development/r-modules/cran-packages.nix
+++ b/pkgs/development/r-modules/cran-packages.nix
@@ -11,7 +11,7 @@ let
   #
   # some packages, e.g. cncaGUI, require X running while installation,
   # so that we use xvfb-run if requireX is true.
-  derive = lib.makeOverridable ({ name, version, sha256, depends ? [], skipTest ? false, requireX ? false, hydraPlatforms ? R.meta.hydraPlatforms  }: buildRPackage {
+  derive = lib.makeOverridable ({ name, version, sha256, depends ? [], doCheck ? true, requireX ? false, hydraPlatforms ? R.meta.hydraPlatforms  }: buildRPackage {
     name = "${name}-${version}";
     src = fetchurl {
       urls = [
@@ -20,7 +20,7 @@ let
       ];
       inherit sha256;
     };
-    inherit skipTest requireX;
+    inherit doCheck requireX;
     propagatedBuildInputs = depends;
     nativeBuildInputs = depends;
     meta.homepage = "http://cran.r-project.org/web/packages/${name}/";
@@ -106,10 +106,10 @@ let
     in
       builtins.listToAttrs nameValuePairs;
 
-  # Overrides package definition to skip tests.
+  # Overrides package definition to skip check.
   # For example,
   #
-  # overrideSkipTests [
+  # overrideSkipCheck [
   #   "foo"
   # ] old
   #
@@ -117,15 +117,15 @@ let
   #
   # {
   #   foo = old.foo.override {
-  #     skipTest = true;
+  #     doCheck = false;
   #   };
   # }
-  overrideSkipTests = packageNames: old:
+  overrideSkipCheck = packageNames: old:
     let
       nameValuePairs = map (name: {
         inherit name;
         value = (builtins.getAttr name old).override {
-          skipTest = true;
+          doCheck = false;
         };
       }) packageNames;
     in
@@ -134,13 +134,13 @@ let
   packagesWithNativeBuildInputs = import ./packages-with-native-build-inputs.nix pkgs;
   packagesWithBuildInputs = import ./packages-with-build-inputs.nix pkgs;
   packagesRequireingX = import ./packages-requireing-x.nix;
-  packagesToSkipTests = import ./packages-to-skip-tests.nix;
+  packagesToSkipCheck = import ./packages-to-skip-check.nix;
 
   defaultOverrides = old: new:
     let old0 = old; in
     let
       old1 = old0 // (overrideRequireX packagesRequireingX old0);
-      old2 = old1 // (overrideSkipTests packagesToSkipTests old1);
+      old2 = old1 // (overrideSkipCheck packagesToSkipCheck old1);
       old3 = old2 // (overrideNativeBuildInputs packagesWithNativeBuildInputs old2);
       old4 = old3 // (overrideBuildInputs packagesWithBuildInputs old3);
       old = old4;
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 72602d1af0f1..bca7c10e0fd2 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -16,10 +16,10 @@ R.stdenv.mkDerivation ({
     runHook postBuild
   '';
 
-  installOptions = if attrs.skipTest or false then
-    "--no-test-load "
+  installFlags = if attrs.doCheck or true then
+    []
   else
-    "";
+    [ "--no-test-load" ];
 
   rCommand = if attrs.requireX or false then
     # Unfortunately, xvfb-run has a race condition even with -a option, so that
@@ -31,7 +31,7 @@ R.stdenv.mkDerivation ({
   installPhase = ''
     runHook preInstall
     mkdir -p $out/library
-    $rCommand CMD INSTALL $installOptions --configure-args="$configureFlags" -l $out/library .
+    $rCommand CMD INSTALL $installFlags --configure-args="$configureFlags" -l $out/library .
     runHook postInstall
   '';
 
@@ -40,6 +40,10 @@ R.stdenv.mkDerivation ({
         ln -s $out/nix-support/propagated-native-build-inputs $out/nix-support/propagated-user-env-packages
     fi
   '';
+
+  checkPhase = ''
+    # noop since R CMD INSTALL tests packages
+  '';
 } // attrs // {
   name = "r-" + name;
 })
diff --git a/pkgs/development/r-modules/packages-to-skip-check.nix b/pkgs/development/r-modules/packages-to-skip-check.nix
new file mode 100644
index 000000000000..b52b7518b1f4
--- /dev/null
+++ b/pkgs/development/r-modules/packages-to-skip-check.nix
@@ -0,0 +1,6 @@
+[
+  "Rmpi" # tries to run MPI processes
+  "gmatrix" # requires CUDA runtime
+  "npRmpi" # tries to run MPI processes
+  "sprint" # tries to run MPI processes
+]
diff --git a/pkgs/development/r-modules/packages-to-skip-tests.nix b/pkgs/development/r-modules/packages-to-skip-tests.nix
deleted file mode 100644
index b52b7518b1f4..000000000000
--- a/pkgs/development/r-modules/packages-to-skip-tests.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-[
-  "Rmpi" # tries to run MPI processes
-  "gmatrix" # requires CUDA runtime
-  "npRmpi" # tries to run MPI processes
-  "sprint" # tries to run MPI processes
-]
