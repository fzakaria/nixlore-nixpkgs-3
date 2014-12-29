From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] pam_krb5: Keep kerberos instead of krb5
Date: Mon, 29 Dec 2014 00:25:54 +0000
Message-ID: <5496.patch.75bc862b3954@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/75bc862b3954faa6ff4a9f1878ba20bd3796e562
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_krb5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/pam_krb5/default.nix b/pkgs/os-specific/linux/pam_krb5/default.nix
index 28f13c9ae7a3..5c0cc033de9f 100644
--- a/pkgs/os-specific/linux/pam_krb5/default.nix
+++ b/pkgs/os-specific/linux/pam_krb5/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pam, krb5 }:
+{ stdenv, fetchurl, pam, kerberos }:
 
 stdenv.mkDerivation rec {
   name = "pam_krb5-2.4.9";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0vcb35shzp406jvvz0pkgqm8qq1qzhgwmkl0nrm0wrrkqlr22rfb";
   };
 
-  buildInputs = [ pam krb5 ];
+  buildInputs = [ pam kerberos ];
 
   meta = with stdenv.lib; {
     homepage = https://fedorahosted.org/pam_krb5;
