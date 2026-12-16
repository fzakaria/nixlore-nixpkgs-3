From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libguestfs: 1.56.2 -> 1.60.1
Date: Wed, 16 Dec 2026 13:35:38 +0000
Message-ID: <603203.patch.b31ac8e795f3@nixpkgs.nixlore.dev>
In-Reply-To: <603203@nixpkgs.nixlore.dev>
References: <603203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603203/commits/b31ac8e795f3c57d4e6e8dd925e0401449fbe03f
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libguestfs/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index b2cf12097e50..697be72f57a6 100644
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
@@ -126,6 +127,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-distro=NixOS"
     "--with-python-installdir=${placeholder "out"}/${python3.sitePackages}"
     "--with-readline"
+    "--with-bash-completion=yes"
+    "--with-bash-completion-dir=${placeholder "out"}/share/bash-completion/completions"
     "CPPFLAGS=-I${lib.getDev libxml2}/include/libxml2"
     "INSTALL_OCAMLLIB=${placeholder "out"}/lib/ocaml"
     "--with-guestfs-path=${placeholder "out"}/lib/guestfs"
@@ -135,8 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -193,6 +196,12 @@ stdenv.mkDerivation (finalAttrs: {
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
