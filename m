From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] phoc: download source from sources.phosh.mobi
Date: Mon, 14 Dec 2026 21:29:09 +0000
Message-ID: <602501.patch.c079c0749da0@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/c079c0749da05b778b2bb219452621b1335f79ce
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212909.vT4uGDQJocafmyoBQZojsy5WMduwVst114N6SpJAciU@z>

This makes the dependency test redundant because the tarball ships all
necessary dependencies.

Also add myself as maintainer.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ph/phoc/package.nix              | 34 ++++---------------
 .../ph/phoc/test-dependency-versions.nix      | 18 ----------
 2 files changed, 7 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ph/phoc/test-dependency-versions.nix

diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index ec5f718b40e8..c23f03ab193d 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
-  callPackage,
+  fetchzip,
   meson,
   ninja,
   pkg-config,
@@ -21,33 +20,18 @@
   libxkbcommon,
   wlroots_0_20,
   libxcb-wm,
-  nix-update-script,
+  directoryListingUpdater,
   nixosTests,
   testers,
   gmobile,
 }:
-
-let
-  # Derived from subprojects/gvdb.wrap
-  gvdb = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "gvdb";
-    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
-    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "phoc";
   version = "0.59.0";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "phoc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yqoGrkkHNBwUwtq29h5zQiIK4puj3B6Wmxvi/vqWOY4=";
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/phoc/phoc-${finalAttrs.version}.tar.xz";
+    hash = "sha256-HKpjBm261eUkJH8ICOa795OUPu5QN6WPAp0zjfxf5qw=";
   };
 
   nativeBuildInputs = [
@@ -76,10 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     gmobile
   ];
 
-  postPatch = ''
-    ln -s ${gvdb} subprojects/gvdb
-  '';
-
   mesonFlags = [ "-Dembed-wlroots=disabled" ];
 
   # Phoc needs its own wlroots patches (text-input-v3 version 2, layer-shell revert).
@@ -101,8 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
     };
-    tests.dependency-versions = callPackage ./test-dependency-versions.nix { inherit gvdb; };
-    updateScript = nix-update-script { };
+    updateScript = directoryListingUpdater { pname = "phoc"; };
   };
 
   meta = {
@@ -113,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zhaofengli
       armelclo
+      ungeskriptet
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ph/phoc/test-dependency-versions.nix b/pkgs/by-name/ph/phoc/test-dependency-versions.nix
deleted file mode 100644
index 2b08e3745f99..000000000000
--- a/pkgs/by-name/ph/phoc/test-dependency-versions.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  lib,
-  runCommand,
-  yq-go,
-  phoc,
-  gvdb,
-}:
-
-runCommand "phoc-test-dependency-versions" { } ''
-  phoc_wants_gvdb_revision="$('${lib.getExe yq-go}' --input-format ini --output-format ini '.wrap-git.revision' '${phoc.src}/subprojects/gvdb.wrap')"
-  phoc_gets_gvdb_revision='${gvdb.rev}'
-
-  if [ "$phoc_wants_gvdb_revision" != "$phoc_gets_gvdb_revision" ]; then
-    echo "Wrong GVDB version! Phoc wants GVDB Git revision $phoc_wants_gvdb_revision but we're providing $phoc_gets_gvdb_revision."
-    exit 1
-  fi
-  touch "$out"
-''
