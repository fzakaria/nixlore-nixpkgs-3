From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pam_ldap: fix build
Date: Fri, 24 Aug 2018 20:55:40 +0000
Message-ID: <45607.patch.9a31b8c5024d@nixpkgs.nixlore.dev>
In-Reply-To: <45607@nixpkgs.nixlore.dev>
References: <45607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45607/commits/9a31b8c5024d97fda0e3bf9846085b13cde483a4
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an upstream perl script needed during build wasn't found, fix path
---
 pkgs/os-specific/linux/pam_ldap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/pam_ldap/default.nix b/pkgs/os-specific/linux/pam_ldap/default.nix
index e7f2c8278e1a..5b34a8bc82b5 100644
--- a/pkgs/os-specific/linux/pam_ldap/default.nix
+++ b/pkgs/os-specific/linux/pam_ldap/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./vers_string
+    substituteInPlace vers_string --replace "cvslib.pl" "./cvslib.pl"
   '';
 
   preInstall = "
