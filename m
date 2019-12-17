From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkDerivation: support version suffix, which is part of derivation name but is not part of meta.name.
Date: Tue, 17 Dec 2019 08:40:35 +0000
Message-ID: <75813.patch.87e05a5f596f@nixpkgs.nixlore.dev>
In-Reply-To: <75813@nixpkgs.nixlore.dev>
References: <75813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75813/commits/87e05a5f596f119dc7dbba1371edbb39e60ed67f
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/amarok/default.nix    |  3 +-
 .../sane/backends/dsseries/default.nix        |  2 +-
 .../pidgin-plugins/purple-discord/default.nix |  5 ++--
 .../science/math/QuadProgpp/default.nix       |  5 ++--
 .../libraries/science/math/mkl/default.nix    | 27 +++++++----------
 .../bazel/bazel-remote/default.nix            |  2 +-
 pkgs/servers/sql/postgresql/default.nix       |  1 +
 pkgs/stdenv/generic/make-derivation.nix       | 19 +++++++++---
 pkgs/tools/package-management/nix/default.nix | 30 ++++++++++---------
 9 files changed, 52 insertions(+), 42 deletions(-)

diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
index cd951701e771..4146add80b32 100644
--- a/pkgs/applications/audio/amarok/default.nix
+++ b/pkgs/applications/audio/amarok/default.nix
@@ -8,7 +8,8 @@
 
 mkDerivation rec {
   pname = "amarok";
-  version = "2.9.0-20190824";
+  version = "2.9.1pre";
+  versionSuffix = "20190824";
 
   src = fetchgit {
     # master has the Qt5 version as of April 2018 but a formal release has not
diff --git a/pkgs/applications/graphics/sane/backends/dsseries/default.nix b/pkgs/applications/graphics/sane/backends/dsseries/default.nix
index d4165be3784f..5112b1ab6468 100644
--- a/pkgs/applications/graphics/sane/backends/dsseries/default.nix
+++ b/pkgs/applications/graphics/sane/backends/dsseries/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsane-dsseries";
-  version = "1.0.5-1";
+  version = "1.0.5-1"; # '-1' is not suffix, but part of version
 
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf100974/${pname}-${version}.x86_64.rpm";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-discord/default.nix
index 6695f8cb69b8..3980fa854fa6 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-discord/default.nix
@@ -1,8 +1,9 @@
 { stdenv, fetchFromGitHub, pkgconfig, pidgin, json-glib }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "purple-discord";
-  version = "unstable-2018-04-10";
+  version = "2018.04.10";
+  versionSuffix = "_" + builtins.substring 0 7 src.rev;
 
   src = fetchFromGitHub {
     owner = "EionRobb";
diff --git a/pkgs/development/libraries/science/math/QuadProgpp/default.nix b/pkgs/development/libraries/science/math/QuadProgpp/default.nix
index 69ccbfc26b40..4f17f6650f4a 100644
--- a/pkgs/development/libraries/science/math/QuadProgpp/default.nix
+++ b/pkgs/development/libraries/science/math/QuadProgpp/default.nix
@@ -2,12 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "QuadProgpp";
-  version = "4b6bd65f09fbff99c172a86d6e96ca74449b323f";
+  version = "1.2.2pre";
+  versionSuffix = "_" + builtins.substring 0 7 src.rev;
 
   src = fetchFromGitHub {
     owner = "liuq";
     repo = "QuadProgpp";
-    rev = version;
+    rev = "4b6bd65f09fbff99c172a86d6e96ca74449b323f";
     sha256 = "02r0dlk2yjpafknvm945vbgs4sl26w2i1gw3pllar9hi364y8hnx";
   };
 
diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
index 382d2c303e3c..6c413a044948 100644
--- a/pkgs/development/libraries/science/math/mkl/default.nix
+++ b/pkgs/development/libraries/science/math/mkl/default.nix
@@ -6,18 +6,11 @@
 let
   # Release notes and download URLs are here:
   # https://registrationcenter.intel.com/en/products/
-  version = "${year}.${spot}.${rel}";
-  year = "2019";
-
-  # Darwin is pinned to 2019.3 because the DMG does not unpack; see here for details:
-  # https://github.com/matthewbauer/undmg/issues/4
-  spot = if stdenvNoCC.isDarwin then "3" else "5";
-  rel = if stdenvNoCC.isDarwin then "199" else "281";
-
-  rpm-ver = "${year}.${spot}-${rel}-${year}.${spot}-${rel}";
-
-  # Intel openmp uses its own versioning, but shares the spot release patch.
-  openmp-ver = "19.0.${spot}-${rel}-19.0.${spot}-${rel}";
+  version = if stdenvNoCC.isDarwin
+    # Darwin is pinned to 2019.3 because the DMG does not unpack; see here for details:
+    # https://github.com/matthewbauer/undmg/issues/4
+    then "2019.3.199"
+    else "2019.5.281";
 
 in stdenvNoCC.mkDerivation {
   pname = "mkl";
@@ -46,11 +39,11 @@ in stdenvNoCC.mkDerivation {
       tar xzvf $f
     done
   '' else ''
-    rpmextract rpm/intel-mkl-cluster-rt-${rpm-ver}.x86_64.rpm
-    rpmextract rpm/intel-mkl-common-c-${rpm-ver}.noarch.rpm
-    rpmextract rpm/intel-mkl-core-${rpm-ver}.x86_64.rpm
-    rpmextract rpm/intel-mkl-core-rt-${rpm-ver}.x86_64.rpm
-    rpmextract rpm/intel-openmp-${openmp-ver}.x86_64.rpm
+    rpmextract rpm/intel-mkl-cluster-rt-*.x86_64.rpm
+    rpmextract rpm/intel-mkl-common-c-*.noarch.rpm
+    rpmextract rpm/intel-mkl-core-20*.x86_64.rpm
+    rpmextract rpm/intel-mkl-core-rt-*.x86_64.rpm
+    rpmextract rpm/intel-openmp-*.x86_64.rpm
   '';
 
   installPhase = ''
diff --git a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
index 2eb5f772f890..8bc516f62abc 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel-remote/default.nix
@@ -8,7 +8,7 @@
 
 buildBazelPackage rec {
   name = "bazel-remote-${version}";
-  version = "2019-01-12";
+  version = "2019.01.12";
 
   src = fetchFromGitHub {
     owner = "buchgr";
diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index 440375db841d..cba39b94dd4d 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -22,6 +22,7 @@ let
   in stdenv.mkDerivation rec {
     pname = "postgresql";
     inherit version;
+    versionSuffix = ".p" + toString (lib.length patches);
 
     src = fetchurl {
       url = "mirror://postgresql/source/v${version}/${pname}-${version}.tar.bz2";
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index a11b280b047e..b40890953c01 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -180,6 +180,14 @@ in rec {
         lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
           (lib.concatLists propagatedDependencies));
 
+      versionSuffixes =
+        (if attrs ? versionSuffix
+          then attrs.versionSuffix
+          else "") +
+        (if stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix
+          then "-${stdenv.hostPlatform.config}"
+          else "");
+
       derivationArg =
         (removeAttrs attrs
           ["meta" "passthru" "pos"
@@ -187,14 +195,17 @@ in rec {
            "__darwinAllowLocalNetworking"
            "__impureHostDeps" "__propagatedImpureHostDeps"
            "sandboxProfile" "propagatedSandboxProfile"])
-        // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
-          name = "${attrs.pname}-${attrs.version}";
-        } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
+        // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname)) (
+          if attrs ? version then {
+            name = "${attrs.pname}-${attrs.version}${versionSuffixes}";
+          }
+          else throw "'pname = ${attrs.pname}' was set but 'version' attribute is missing in ${pos.file}" )
+        // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name))) {
           # Fixed-output derivations like source tarballs shouldn't get a host
           # suffix. But we have some weird ones with run-time deps that are
           # just used for their side-affects. Those might as well since the
           # hash can't be the same. See #32986.
-          name = "${attrs.name or "${attrs.pname}-${attrs.version}"}-${stdenv.hostPlatform.config}";
+          name = "${attrs.name}-${stdenv.hostPlatform.config}";
         } // {
           builder = attrs.realBuilder or stdenv.shell;
           args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 5c55ac31588c..20530a16af60 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -19,18 +19,20 @@ common =
   , withLibseccomp ? lib.any (lib.meta.platformMatch stdenv.hostPlatform) libseccomp.meta.platforms, libseccomp
   , withAWS ? stdenv.isLinux || stdenv.isDarwin, aws-sdk-cpp
 
-  , name, suffix ? "", src, includesPerl ? false, fromGit ? false
+  , version, suffix ? "", src, includesPerl ? false, fromGit ? false
 
-  }:
+  }@attrs:
   let
      sh = busybox-sandbox-shell;
      nix = stdenv.mkDerivation rec {
-      inherit name src;
-      version = lib.getVersion name;
+      pname = "nix";
+      version = attrs.version;
+      versionSuffix = suffix;
+      VERSION_SUFFIX = suffix;
 
-      is20 = lib.versionAtLeast version "2.0pre";
+      inherit src;
 
-      VERSION_SUFFIX = lib.optionalString fromGit suffix;
+      is20 = lib.versionAtLeast version "2.0pre";
 
       outputs = [ "out" "dev" "man" "doc" ];
 
@@ -161,9 +163,9 @@ in rec {
   nix = nixStable;
 
   nix1 = callPackage common rec {
-    name = "nix-1.11.16";
+    version = "1.11.16";
     src = fetchurl {
-      url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
+      url = "http://nixos.org/releases/nix/nix-${version}/nix-${version}.tar.xz";
       sha256 = "0ca5782fc37d62238d13a620a7b4bff6a200bab1bd63003709249a776162357c";
     };
 
@@ -174,9 +176,9 @@ in rec {
   };
 
   nixStable = callPackage common (rec {
-    name = "nix-2.3.1";
+    version = "2.3.1";
     src = fetchurl {
-      url = "http://nixos.org/releases/nix/${name}/${name}.tar.xz";
+      url = "http://nixos.org/releases/nix/nix-${version}/nix-${version}.tar.xz";
       sha256 = "bb6578e9f20eebab6d78469ecc59c450ac54f276e5a86a882015d98fecb1bc7b";
     };
 
@@ -186,8 +188,8 @@ in rec {
   });
 
   nixUnstable = lib.lowPrio (callPackage common rec {
-    name = "nix-2.3${suffix}";
-    suffix = "pre6895_84de821";
+    version = "2.3pre";
+    suffix = "6895_84de821";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
@@ -200,8 +202,8 @@ in rec {
   });
 
   nixFlakes = lib.lowPrio (callPackage common rec {
-    name = "nix-2.4${suffix}";
-    suffix = "pre20191022_9cac895";
+    version = "2.4pre";
+    suffix = "20191022_9cac895";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
