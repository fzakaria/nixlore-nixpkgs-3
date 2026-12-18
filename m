From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgnome-keyring: drop
Date: Fri, 18 Dec 2026 10:17:11 +0000
Message-ID: <604135.patch.14d7567b9ad5@nixpkgs.nixlore.dev>
In-Reply-To: <604135@nixpkgs.nixlore.dev>
References: <604135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604135/commits/14d7567b9ad5f4ae9db13939a591b3fce1920d51
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgnome-keyring/package.nix  | 73 -------------------
 .../configuration-hackage2nix/broken.yaml     |  1 +
 pkgs/top-level/aliases.nix                    |  1 +
 .../top-level/pkg-config/pkg-config-data.json |  5 --
 4 files changed, 2 insertions(+), 78 deletions(-)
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
index c33bb7bdf31b..49b9121f88c1 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2215,6 +2215,7 @@ broken-packages:
   - glue-ekg # failure in job https://hydra.nixos.org/build/307518731 at 2025-09-19
   - gmap # failure in job https://hydra.nixos.org/build/309814029 at 2025-10-15
   - gnutls # failure in job https://hydra.nixos.org/build/252734570 at 2024-03-16
+  - gnome-keyring # # depends on libgnome-keyring, which has been dropped from Nixpkgs
   - goa # failure in job https://hydra.nixos.org/build/233193916 at 2023-09-02
   - goal-core # failure in job https://hydra.nixos.org/build/233242261 at 2023-09-02
   - goatee # failure in job https://hydra.nixos.org/build/233220875 at 2023-09-02
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..17e54ceca687 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1534,6 +1534,7 @@ mapAliases {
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
