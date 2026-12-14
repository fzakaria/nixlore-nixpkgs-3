From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] xdg-desktop-portal-phosh: 0.55.0 -> 0.59.0
Date: Mon, 14 Dec 2026 21:29:06 +0000
Message-ID: <602501.patch.f43af5434214@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/f43af54342143451782eebc840d3e900cbd7aa8c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212906.t-281IKufVdKc0buOkDijn1DL5yQ5iCrt2hb1qyI06M@z>

* Update to 0.59.0
* Download source from sources.phosh.mobi
* Use directoryListingUpdater for updateScript
* Add myself as maintainer
* Use phosh-file-selector source from nixpkgs
* Wrap using wrapGAppsHook4

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../xd/xdg-desktop-portal-phosh/package.nix   | 92 +++++++++++++------
 1 file changed, 62 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
index dad0df845565..3d2536f4c5c3 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchurl,
   gnome-desktop,
   libadwaita,
   meson,
@@ -15,36 +15,47 @@
   glib,
   rustPlatform,
   gettext,
+  phosh-file-selector,
+  common-updater-scripts,
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
+  symlinkJoin,
+  wrapGAppsHook4,
 }:
-let
-  # Derived from subprojects/pfs.wrap
-  pfs = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "pfs";
-    tag = "v0.1.0";
-    hash = "sha256-u0Ac3DJ0FaawlRNQwPp6tVKJkUaFHH/r1T0QRa4bIaU=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-phosh";
-  version = "0.55.0";
+  version = "0.59.0";
+
+  src = fetchurl {
+    url = "https://sources.phosh.mobi/releases/xdg-desktop-portal-phosh/xdg-desktop-portal-phosh-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ckM1k6nWFlh2X7bGJAQDdlxqwZqDVz8j12z9jDNbkdE=";
+  };
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    group = "World";
-    owner = "Phosh";
-    repo = "xdg-desktop-portal-phosh";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-oHjBuQ9kD1RnBKSi+w3xxYBPrByzqsmKVOMIoHepoyQ=";
+  # TODO: Drop `phosh-file-selector.cargoDeps` once pfs is available as a crate
+  cargoDeps = symlinkJoin {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-vendor";
+    paths = [
+      finalAttrs.cargoDepsPortal
+      phosh-file-selector.cargoDeps
+    ];
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
+  cargoDepsPortal = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-cPuyI0PtdbAgbZ3ZCTRIBcjNROVi0wCHSfST+kzJSd4=";
+    hash = "sha256-MxdJQy/ABawFWqAsM57GQA03Ki2yaq/yh6F96yi3OrQ=";
   };
 
+  # TODO: Drop `postPatch` once pfs is available as a crate
+  postPatch = ''
+    cp -rf ${phosh-file-selector.src} subprojects/pfs
+    chmod +w -R subprojects/pfs # Allow patches for subprojects to work
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -56,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     gettext
     glib
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -66,19 +78,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  prePatch = ''
-    cp -r ${pfs} subprojects/pfs
-    chmod +w -R subprojects/pfs # Allow patches for subprojects to work
-    # xdg-desktop-portal-phosh's Cargo.lock closes over pfs and its dependencies,
-    # making pfs's own lockfile extraneous.
-    rm subprojects/pfs/Cargo.lock
-  '';
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (directoryListingUpdater {
+        pname = "xdg-desktop-portal-phosh";
+      })
+      {
+        command = [
+          "sh"
+          "-c"
+          ''
+            PATH=${
+              lib.makeBinPath [
+                common-updater-scripts
+              ]
+            }
+            update-source-version xdg-desktop-portal-phosh \
+              --ignore-same-version \
+              --source-key=cargoDepsPortal.vendorStaging > /dev/null
+          ''
+        ];
+        supportedFeatures = [ "silent" ];
+      }
+    ];
+  };
 
   meta = {
     description = "A backend implementation for xdg-desktop-portal that is using GTK/GNOME/Phosh to provide interfaces that aren't provided by the GTK portal";
     homepage = "https://gitlab.gnome.org/World/Phosh/xdg-desktop-portal-phosh";
     changelog = "https://gitlab.gnome.org/World/Phosh/xdg-desktop-portal-phosh/-/blob/main/NEWS";
-    maintainers = with lib.maintainers; [ armelclo ];
+    maintainers = with lib.maintainers; [
+      armelclo
+      ungeskriptet
+    ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
   };
