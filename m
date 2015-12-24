From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libvirt: fix including libpcap
Date: Thu, 24 Dec 2015 10:13:26 +0000
Message-ID: <11924.patch.876a182b662e@nixpkgs.nixlore.dev>
In-Reply-To: <11924@nixpkgs.nixlore.dev>
References: <11924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11924/commits/876a182b662e05b38046da6b3df1783374a49e02
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 2c31ef323f20..1c90b06f5b14 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     pkgconfig libxml2 gnutls perl python readline
     gettext libtasn1 libgcrypt yajl makeWrapper
-    libxslt xhtml1 perlPackages.XMLXPath curl
+    libxslt xhtml1 perlPackages.XMLXPath curl libpcap
   ] ++ stdenv.lib.optionals stdenv.isLinux [
     libpciaccess devicemapper lvm2 utillinux udev libcap_ng libnl numad numactl
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
