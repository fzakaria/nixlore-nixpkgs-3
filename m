From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libguestfs: 1.56.2 -> 1.60.1
Date: Sat, 26 Dec 2026 18:36:55 +0000
Message-ID: <607728.patch.fcc57b6fbcba@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728/commits/fcc57b6fbcbaa310aa8e09be81ebb883c13ac81f
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226183655.XOaLPVw54ukmE2WqOxWacDNIrDJa_1H4kKPauZpK5o4@z>

since 1.60, the default hypervisor is not configurable at compile time anymore,
and only looked up in PATH. to make libguestfs work without qemu in PATH, we
hardcode the qemu-system-... path instead. we also hardcode references to
qemu-img, which fixes an existing reliance on qemu-img in PATH.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libguestfs/package.nix | 29 ++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index b2cf12097e50..e0f7b58452d7 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  gitUpdater,
   pkg-config,
   autoreconfHook,
   makeWrapper,
@@ -46,11 +47,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-  version = "1.56.2";
+  version = "1.60.1";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-u0SJGnleC3khPO4sSRSVpt1ksh9ydEVZFzDX94kBaJo=";
+    hash = "sha256-YxHGhnAMKTySqegEB0BA9K5Tb8vO8KaZc/QYx300Qek=";
   };
 
   strictDeps = true;
@@ -117,6 +118,18 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Use the FUSE 3 unmount helper instead of relying on FUSE 2 being installed.
     substituteInPlace fuse/guestunmount.c --replace-fail fusermount fusermount3
+
+    # The default hypervisor and qemu-img are looked up in PATH at runtime. We
+    # hardcode store paths instead, so that programs linking libguestfs
+    # directly (language bindings, guestfs-tools, virt-v2v) work without qemu
+    # in PATH.
+    # LIBGUESTFS_HV / LIBGUESTFS_QEMU still override the default hypervisor.
+    substituteInPlace lib/launch-direct.c \
+      --replace-fail '"qemu-system-' '"${qemu}/bin/qemu-system-'
+    substituteInPlace lib/create.c lib/appliance-kcmdline.c lib/info.c \
+      --replace-fail 'guestfs_int_cmd_add_arg (cmd, "qemu-img")' 'guestfs_int_cmd_add_arg (cmd, "${qemu}/bin/qemu-img")'
+    substituteInPlace lib/info.c \
+      --replace-fail '"qemu-img --help | "' '"${qemu}/bin/qemu-img --help | "'
   '';
 
   configureFlags = [
@@ -126,6 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-distro=NixOS"
     "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}"
     "--with-readline"
+    "--with-bash-completion=yes"
+    "--with-bash-completion-dir=${placeholder "out"}/share/bash-completion/completions"
     "CPPFLAGS=-I${lib.getDev libxml2}/include/libxml2"
     "INSTALL_OCAMLLIB=${placeholder "out"}/lib/ocaml"
     "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
@@ -135,8 +150,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (fetchpatch {
       name = "libguestfs-fuse3.patch";
-      url = "https://salsa.debian.org/libvirt-team/libguestfs/-/raw/debian/1%251.56.2-5/debian/patches/Add-FUSE-3-support.patch";
-      hash = "sha256-kbOG80ewMgB03KmUxqBKZ0Ekz292zYD5qsa5n2ZuocE=";
+      url = "https://salsa.debian.org/libvirt-team/libguestfs/-/raw/debian/1%251.60.1-2/debian/patches/Add-FUSE-3-support.patch";
+      hash = "sha256-Vl9nQPoZCI5NSezAqKCTRghVIfedV8Twcpb4jrz7BcY=";
     })
     ./libguestfs-syms.patch
     # Fixes PERL Sys-Guestfs build failure
@@ -193,6 +208,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/libguestfs/libguestfs";
+    rev-prefix = "v";
+    odd-unstable = true;
+  };
+
   meta = {
     description = "Tools for accessing and modifying virtual machine disk images";
     license = with lib.licenses; [
