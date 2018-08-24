From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nss_ldap: fix build
Date: Fri, 24 Aug 2018 20:55:41 +0000
Message-ID: <45607.patch.9a057401d849@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607/commits/9a057401d849bc541cce2055fb1509ea2bc62b2c
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an upstream perl script needed during build wasn't found, fix path
---
 pkgs/os-specific/linux/nss_ldap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nss_ldap/default.nix b/pkgs/os-specific/linux/nss_ldap/default.nix
index ef0bdc4f1266..c23eb19a482a 100644
--- a/pkgs/os-specific/linux/nss_ldap/default.nix
+++ b/pkgs/os-specific/linux/nss_ldap/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
   preConfigure = ''
     patchShebangs ./vers_string
     sed -i s,vers_string,./vers_string, Makefile*
+    substituteInPlace vers_string --replace "cvslib.pl" "./cvslib.pl"
   '';
 
   patches = [ ./crashes.patch ];
