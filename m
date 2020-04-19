From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libvirt: add audit support
Date: Sun, 19 Apr 2020 13:44:29 +0000
Message-ID: <85562.patch.ee6f5f6514f8@nixpkgs.nixlore.dev>
In-Reply-To: <85562@nixpkgs.nixlore.dev>
References: <85562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85562/commits/ee6f5f6514f865832671f3983296f80c94ecb9fb
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 65b23306c5b5..c0be89121aa7 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -4,7 +4,7 @@
 , iproute, iptables, readline, lvm2, utillinux, systemd, libpciaccess, gettext
 , libtasn1, ebtables, libgcrypt, yajl, pmutils, libcap_ng, libapparmor
 , dnsmasq, libnl, libpcap, libxslt, xhtml1, numad, numactl, perlPackages
-, curl, libiconv, gmp, zfs, parted, bridge-utils, dmidecode
+, curl, libiconv, gmp, zfs, parted, bridge-utils, dmidecode, audit
 , enableXen ? false, xen ? null
 , enableIscsi ? false, openiscsi
 , enableCeph ? false, ceph
@@ -39,7 +39,7 @@ in stdenv.mkDerivation rec {
     libxslt xhtml1 perlPackages.XMLXPath curl libpcap glib
   ] ++ optionals stdenv.isLinux [
     libpciaccess lvm2 utillinux systemd libnl numad zfs
-    libapparmor libcap_ng numactl attr parted
+    libapparmor audit libcap_ng numactl attr parted
   ] ++ optionals (enableXen && stdenv.isLinux && stdenv.isx86_64) [
     xen
   ] ++ optionals enableIscsi [
@@ -81,6 +81,7 @@ in stdenv.mkDerivation rec {
     "--with-attr"
     "--with-apparmor"
     "--with-secdriver-apparmor"
+    "--with-audit"
     "--with-numad"
     "--with-macvtap"
     "--with-virtualport"
