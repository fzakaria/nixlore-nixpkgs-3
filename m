From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] xdg-desktop-portal-phosh: 0.55.0 -> 0.59.0
Date: Mon, 14 Dec 2026 21:29:05 +0000
Message-ID: <602501.patch.09d9016a9da5@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/09d9016a9da5e6907bd2a294993de57955046838
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212905.sbuIl1aWqVkK5P2uIHenxKmbLKiSM6Hna_HRi_tTCyg@z>

* Update to 0.59.0
* Download source from sources.phosh.mobi
* Use directoryListingUpdater for updateScript
* Add myself as maintainer
* Use phosh-file-selector source from nixpkgs
* Wrap using wrapGAppsHook4
* Extend nixosTests.phosh to check XDG Desktop Portals

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/tests/phosh.nix                         |  9 +-
 .../xd/xdg-desktop-portal-phosh/package.nix   | 96 +++++++++++++------
 2 files changed, 73 insertions(+), 32 deletions(-)

diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
index a2be59bda895..4a1c5ac30421 100644
--- a/nixos/tests/phosh.nix
+++ b/nixos/tests/phosh.nix
@@ -1,6 +1,7 @@
 { pkgs, ... }:
 let
   pin = "1234";
+  user = "nixos";
 in
 {
   name = "phosh";
@@ -12,14 +13,14 @@ in
     phone =
       { config, pkgs, ... }:
       {
-        users.users.nixos = {
+        users.users.${user} = {
           isNormalUser = true;
           password = pin;
         };
 
         services.desktopManager.phosh = {
           enable = true;
-          user = "nixos";
+          inherit user;
           group = "users";
 
           phocConfig = {
@@ -83,5 +84,9 @@ in
        phone.send_chars("\n")
        phone.wait_for_text("Tweak advanced mobile settings");
        phone.screenshot("04settings")
+
+    with subtest("Check if XDG Desktop Portals start"):
+      phone.succeed("systemctl --machine=${user}@ --user is-active xdg-desktop-portal-phosh.service")
+      phone.succeed("systemctl --machine=${user}@ --user is-active xdg-desktop-portal-phrosh.service")
   '';
 }
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
index dad0df845565..b3cb44c41fed 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-phosh/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchzip,
   gnome-desktop,
   libadwaita,
   meson,
@@ -15,36 +15,48 @@
   glib,
   rustPlatform,
   gettext,
+  phosh-file-selector,
+  common-updater-scripts,
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
+  symlinkJoin,
+  wrapGAppsHook4,
+  nixosTests,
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
+  src = fetchzip {
+    url = "https://sources.phosh.mobi/releases/xdg-desktop-portal-phosh/xdg-desktop-portal-phosh-${finalAttrs.version}.tar.xz";
+    hash = "sha256-9OFeh7i2AVx5vpCEycS4WVfg7/VyUZtYowDY56yvVeE=";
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
@@ -56,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     gettext
     glib
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -66,19 +79,42 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  prePatch = ''
-    cp -r ${pfs} subprojects/pfs
-    chmod +w -R subprojects/pfs # Allow patches for subprojects to work
-    # xdg-desktop-portal-phosh's Cargo.lock closes over pfs and its dependencies,
-    # making pfs's own lockfile extraneous.
-    rm subprojects/pfs/Cargo.lock
-  '';
+  passthru = {
+    tests = {
+      inherit (nixosTests) phosh;
+    };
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
