From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libguestfs-appliance: rename to libguestfs-appliance-fedora
Date: Sat, 26 Dec 2026 18:36:59 +0000
Message-ID: <607728.patch.7df1558281f6@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/7df1558281f6b651cc9db56489b3a51f3cf95b17
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guestfs-tools-nix/package.nix |  2 +-
 pkgs/by-name/gu/guestfs-tools/package.nix     |  8 ++--
 .../libguestfs-appliance-fedora/package.nix   | 39 +++++++++++++++++++
 .../li/libguestfs-appliance/package.nix       | 39 -------------------
 .../package.nix                               | 28 +++++++++++++
 .../li/libguestfs-with-appliance/package.nix  | 28 -------------
 pkgs/by-name/vi/virt-v2v/package.nix          |  4 +-
 pkgs/top-level/aliases.nix                    |  2 +
 8 files changed, 76 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
 delete mode 100644 pkgs/by-name/li/libguestfs-appliance/package.nix
 create mode 100644 pkgs/by-name/li/libguestfs-with-appliance-fedora/package.nix
 delete mode 100644 pkgs/by-name/li/libguestfs-with-appliance/package.nix

diff --git a/pkgs/by-name/gu/guestfs-tools-nix/package.nix b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
index 34efef513697..88e4f815ece8 100644
--- a/pkgs/by-name/gu/guestfs-tools-nix/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools-nix/package.nix
@@ -7,7 +7,7 @@
 
 # guestfs-tools built against the Nix-built appliance.
 (guestfs-tools.override {
-  libguestfs-with-appliance = libguestfs-with-appliance-nix;
+  libguestfs-with-appliance-fedora = libguestfs-with-appliance-nix;
   qemu = qemu_kvm;
 }).overrideAttrs
   (prevAttrs: {
diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index 6f4ffd401b7a..76bd6c8c4576 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -13,7 +13,7 @@
   gnupg,
   hivex,
   json_c,
-  libguestfs-with-appliance,
+  libguestfs-with-appliance-fedora,
   libosinfo,
   libvirt,
   libxml2,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     hivex
     json_c
-    libguestfs-with-appliance
+    libguestfs-with-appliance-fedora
     libosinfo
     libvirt
     libxml2
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = [
-    "LIBGUESTFS_PATH=${libguestfs-with-appliance}/lib/guestfs"
+    "LIBGUESTFS_PATH=${libguestfs-with-appliance-fedora}/lib/guestfs"
   ];
 
   installFlags = [
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
         makeFullPerlPath [
           hivex
           libintl-perl
-          libguestfs-with-appliance
+          libguestfs-with-appliance-fedora
         ]
       }
 
diff --git a/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
new file mode 100644
index 000000000000..d37874c21f1f
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-appliance-fedora/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "libguestfs-appliance-fedora";
+  version = "1.61.7";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
+    hash = "sha256-VNkbmpqUoYZHf2dUNT0f8mJ5QVu+0kRDB5rNqutXyS8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp README.fixed initrd kernel root $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "VM appliance disk image used in libguestfs package";
+    homepage = "https://libguestfs.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ lukts30 ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
+  };
+}
diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
deleted file mode 100644
index 20d5b9f84384..000000000000
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "libguestfs-appliance";
-  version = "1.61.7";
-
-  src = fetchurl {
-    url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-VNkbmpqUoYZHf2dUNT0f8mJ5QVu+0kRDB5rNqutXyS8=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp README.fixed initrd kernel root $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "VM appliance disk image used in libguestfs package";
-    homepage = "https://libguestfs.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    maintainers = with lib.maintainers; [ lukts30 ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
-  };
-}
diff --git a/pkgs/by-name/li/libguestfs-with-appliance-fedora/package.nix b/pkgs/by-name/li/libguestfs-with-appliance-fedora/package.nix
new file mode 100644
index 000000000000..b8764514a3ee
--- /dev/null
+++ b/pkgs/by-name/li/libguestfs-with-appliance-fedora/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  libguestfs,
+  libguestfs-appliance-fedora,
+}:
+
+let
+  appliance = libguestfs-appliance-fedora;
+  # check explicit forward compatibility declaration:
+  # then do not warn if older appliance if known to work fine with newer libguestfs
+  libguestfsCompatible =
+    if lib.hasAttr "libguestfsCompatible" appliance then
+      appliance.libguestfsCompatible libguestfs
+    else
+      false;
+in
+# https://github.com/NixOS/nixpkgs/issues/280881
+lib.warnIf
+  (
+    builtins.compareVersions (lib.versions.majorMinor libguestfs.version) (
+      lib.versions.majorMinor appliance.version
+    ) > 0
+    && !libguestfsCompatible
+  )
+  "libguestfs has a different version than ${appliance.pname} (${libguestfs.version} > ${appliance.version}), runtime errors may occur!"
+
+  libguestfs.override
+  { inherit appliance; }
diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
deleted file mode 100644
index 255177a193ba..000000000000
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  libguestfs,
-  libguestfs-appliance,
-}:
-
-let
-  appliance = libguestfs-appliance;
-  # check explicit forward compatibility declaration:
-  # then do not warn if older appliance if known to work fine with newer libguestfs
-  libguestfsCompatible =
-    if lib.hasAttr "libguestfsCompatible" appliance then
-      appliance.libguestfsCompatible libguestfs
-    else
-      false;
-in
-# https://github.com/NixOS/nixpkgs/issues/280881
-lib.warnIf
-  (
-    builtins.compareVersions (lib.versions.majorMinor libguestfs.version) (
-      lib.versions.majorMinor appliance.version
-    ) > 0
-    && !libguestfsCompatible
-  )
-  "libguestfs has a different version than ${appliance.pname} (${libguestfs.version} > ${appliance.version}), runtime errors may occur!"
-
-  libguestfs.override
-  { inherit appliance; }
diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
index 051b6c1fa24d..aafff4791a9c 100644
--- a/pkgs/by-name/vi/virt-v2v/package.nix
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -18,7 +18,7 @@
   libxml2,
   json_c,
   glib,
-  libguestfs-with-appliance,
+  libguestfs-with-appliance-fedora,
   cdrkit,
   nbdkit,
   withWindowsGuestSupport ? true,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     bash-completion
     perl
-    libguestfs-with-appliance
+    libguestfs-with-appliance-fedora
     qemu
     cpio
     cdrkit
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..1cb420d6c1c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1534,6 +1534,8 @@ mapAliases {
   libgme = throw "'libgme' has been renamed to/replaced by 'game-music-emu'"; # Converted to throw 2025-10-27
   libgnome-games-support_2_0 = throw "'libgnome-games-support_2_0' has been removed. Upstream has converted this library to a copylib and no more releases will happen"; # Added 2026-03-27
   libgnome-keyring3 = throw "'libgnome-keyring3' has been renamed to/replaced by 'libgnome-keyring'"; # Converted to throw 2025-10-27
+  libguestfs-appliance = warnAlias "'libguestfs-appliance' has been renamed to 'libguestfs-appliance-fedora'. Also consider using 'libguestfs-appliance-nix' instead" libguestfs-appliance-fedora; # Added 2026-12-25
+  libguestfs-with-appliance = warnAlias "'libguestfs-with-appliance' has been renamed to 'libguestfs-with-appliance-fedora'. Also consider using 'libguestfs-with-appliance-nix' instead" libguestfs-with-appliance-fedora; # Added 2026-12-25
   libheimdal = throw "'libheimdal' has been renamed to/replaced by 'heimdal'"; # Converted to throw 2025-10-27
   libHX = libhx; # Added 2026-02-08
   libICE = libice; # Added 2026-02-04
