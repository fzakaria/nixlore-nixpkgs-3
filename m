From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] lxc: rely on propagated findXMLCatalogs hook
Date: Wed, 22 Nov 2017 22:23:05 +0000
Message-ID: <31952.patch.089733f574b9@nixpkgs.nixlore.dev>
In-Reply-To: <31952@nixpkgs.nixlore.dev>
References: <31952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31952/commits/089733f574b94464e5e791eba3af42cd84b0ee22
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lxc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
index a8668313465a..ef313282f2f7 100644
--- a/pkgs/os-specific/linux/lxc/default.nix
+++ b/pkgs/os-specific/linux/lxc/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook pkgconfig perl docbook2x python3Packages.wrapPython
+    docbook_xml_dtd_45
   ];
   buildInputs = [
     pam libapparmor gnutls libselinux libseccomp libcap
@@ -32,8 +33,6 @@ stdenv.mkDerivation rec {
     sed -i '/chmod u+s/d' src/lxc/Makefile.am
   '';
 
-  XML_CATALOG_FILES = "${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
-
   configureFlags = [
     "--enable-pam"
     "--localstatedir=/var"
