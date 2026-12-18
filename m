From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgnome-keyring: drop
Date: Fri, 18 Dec 2026 10:17:11 +0000
Message-ID: <604135.patch.4fb66726fe8d@nixpkgs.nixlore.dev>
In-Reply-To: <604135@nixpkgs.nixlore.dev>
References: <604135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604135/commits/4fb66726fe8dc4c328688248152d964173599f7a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgnome-keyring/package.nix  | 73 -------------------
 .../configuration-hackage2nix/broken.yaml     |  1 +
 .../haskell-modules/hackage-packages.nix      |  8 +-
 pkgs/top-level/aliases.nix                    |  1 +
 .../top-level/pkg-config/pkg-config-data.json |  5 --
 5 files changed, 7 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgnome-keyring/package.nix

diff --git a/pkgs/by-name/li/libgnome-keyring/package.nix b/pkgs/by-name/li/libgnome-keyring/package.nix
deleted file mode 100644
index 416d02232eda..000000000000
--- a/pkgs/by-name/li/libgnome-keyring/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  glib,
-  dbus,
-  libgcrypt,
-  pkg-config,
-  intltool,
-  gobject-introspection,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libgnome-keyring";
-  version = "3.12.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgnome-keyring/${lib.versions.majorMinor finalAttrs.version}/libgnome-keyring-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xMF4+7BfcqzEhNIt2wVo91MsQJsKE+BlE/9UuR6Ud4M=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-  propagatedBuildInputs = [
-    glib
-    gobject-introspection
-    dbus
-    libgcrypt
-  ];
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-
-  configureFlags = [
-    # not ideal to use -config scripts but it's not possible switch it to pkg-config
-    # binaries in dev have a for build shebang
-    "LIBGCRYPT_CONFIG=${lib.getExe' (lib.getDev libgcrypt) "libgcrypt-config"}"
-  ];
-
-  postPatch = ''
-    # uses pkg-config in some places and uses the correct $PKG_CONFIG in some
-    # it's an ancient library so it has very old configure scripts and m4
-    substituteInPlace ./configure \
-      --replace "pkg-config" "$PKG_CONFIG"
-  '';
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Framework for managing passwords and other secrets";
-    homepage = "https://gitlab.gnome.org/Archive/libgnome-keyring";
-    changelog = "https://gitlab.gnome.org/Archive/libgnome-keyring/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    pkgConfigModules = [ "gnome-keyring-1" ];
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-
-    longDescription = ''
-      gnome-keyring is a program that keeps password and other secrets for
-      users. The library libgnome-keyring is used by applications to integrate
-      with the gnome-keyring system.
-    '';
-  };
-})
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2701ae1daa68..8db06db5aa1c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2319,6 +2319,7 @@ broken-packages:
   - glue-ekg # failure in job https://hydra.nixos.org/build/307518731 at 2025-09-19
   - gmap # failure in job https://hydra.nixos.org/build/309814029 at 2025-10-15
   - gnutls # failure in job https://hydra.nixos.org/build/252734570 at 2024-03-16
+  - gnome-keyring # # depends on libgnome-keyring, which has been dropped from Nixpkgs
   - goa # failure in job https://hydra.nixos.org/build/233193916 at 2023-09-02
   - goal-core # failure in job https://hydra.nixos.org/build/233242261 at 2023-09-02
   - goatee # failure in job https://hydra.nixos.org/build/233220875 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 93913ec2aed3..3e901a17d12d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -284279,8 +284279,10 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "Bindings for libgnome-keyring";
       license = lib.licenses.gpl3Only;
+      hydraPlatforms = lib.platforms.none;
+      broken = true;
     }
-  ) { inherit (pkgs) libgnome-keyring; };
+  ) { libgnome-keyring = null; };
 
   gnomevfs =
     callPackage
@@ -589331,7 +589333,7 @@ self: {
       )
       {
         raptor2 = null;
-        inherit (pkgs) redland;
+        redland = null;
       };
 
   redo = callPackage (
@@ -656008,7 +656010,7 @@ self: {
       license = lib.licenses.bsd3;
       maintainers = [ lib.maintainers.thielema ];
     }
-  ) { sox = pkgs.sox_ng; };
+  ) { sox = null; };
 
   soyuz = callPackage (
     {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7881b2651e5d..afc4d262e12e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1556,6 +1556,7 @@ mapAliases {
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-games-support_2_0 = throw "'libgnome-games-support_2_0' has been removed. Upstream has converted this library to a copylib and no more releases will happen"; # Added 2026-03-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
+  libgnome-keyring = throw "'libgnome-keyring' has been removed as it is unmaintained upstream, switch to libsecret"; # Added 2026-12-18
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
   libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 70e39cce95fb..2fffc533672d 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -254,11 +254,6 @@
         "freeglut"
       ]
     },
-    "gnome-keyring-1": {
-      "attrPath": [
-        "libgnome-keyring"
-      ]
-    },
     "gobject-2.0": {
       "attrPath": [
         "glib"
