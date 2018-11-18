From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] smbldap-tools: remove
Date: Sun, 18 Nov 2018 18:26:40 +0000
Message-ID: <50614.patch.bd73a3f1c786@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614/commits/bd73a3f1c7867d3ea986517bc8cffde8566df847
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gna.org forge is closed and upstream repo was not relocated
---
 .../tools/networking/smbldaptools/default.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 2 files changed, 36 deletions(-)
 delete mode 100644 pkgs/tools/networking/smbldaptools/default.nix

diff --git a/pkgs/tools/networking/smbldaptools/default.nix b/pkgs/tools/networking/smbldaptools/default.nix
deleted file mode 100644
index 81f8361fa2a6..000000000000
--- a/pkgs/tools/networking/smbldaptools/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{stdenv, fetchurl, perl, perlldap, makeWrapper, CryptSmbHash, DigestSHA1}:
-
-let
-  version = "0.9.11";
-in
-stdenv.mkDerivation {
-  name = "smbldap-tools-${version}";
-  src = fetchurl {
-    url = "http://download.gna.org/smbldap-tools/sources/${version}/smbldap-tools-${version}.tar.gz";
-    sha256 = "1xcxmpz74r82vjp731axyac3cyksfiarz9jk5g5m2bzfdixkq9mz";
-  };
-
-  buildInputs = [ perl perlldap makeWrapper CryptSmbHash DigestSHA1 ];
-
-  preConfigure = ''
-    export configureFlags="$configureFlags --with-perl-libdir=$out/lib/perl5/site_perl"
-  '';
-
-  postInstall = ''
-    for i in $out/sbin/*; do
-      wrapProgram $i \
-        --prefix PERL5LIB : $PERL5LIB:$out/lib/perl5/site_perl
-    done
-  '';
-
-  meta = {
-    homepage = http://gna.org/projects/smbldap-tools/;
-    description = "SAMBA LDAP tools";
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d90d69bf7edf..ef0c35efd572 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5415,10 +5415,6 @@ with pkgs;
   smarty3 = callPackage ../development/libraries/smarty3 { };
   smarty3-i18n = callPackage ../development/libraries/smarty3-i18n { };
 
-  smbldaptools = callPackage ../tools/networking/smbldaptools {
-    inherit (perlPackages) perlldap CryptSmbHash DigestSHA1;
-  };
-
   smbnetfs = callPackage ../tools/filesystems/smbnetfs {};
 
   smenu = callPackage ../tools/misc/smenu { };
