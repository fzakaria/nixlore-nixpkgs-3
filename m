From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libkrb5: allow undefined symbols in shared libraries
Date: Fri, 01 Apr 2016 22:06:09 +0000
Message-ID: <14379.patch.a073546964bf@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379/commits/a073546964bf19670589b0179b8f67617065c2af
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kerberos/krb5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 5b2b09542037..e44c7d679d09 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -47,6 +47,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  # Used during building; results seem fine.
+  NIX_ENFORCE_NO_SHLIB_UNDEFINED = false;
+
   meta = {
     description = "MIT Kerberos 5";
     homepage = http://web.mit.edu/kerberos/;
