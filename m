From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add rakudo & rakudo-star
Date: Fri, 28 Mar 2014 23:47:19 +0000
Message-ID: <2054.patch.d4814e06d8bc@nixpkgs.nixlore.dev>
In-Reply-To: <2054@nixpkgs.nixlore.dev>
References: <2054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2054/commits/d4814e06d8bcdf2162755c0a7617dbc420e61383
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/compilers/rakudo/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/compilers/rakudo/default.nix

diff --git a/pkgs/development/compilers/rakudo/default.nix b/pkgs/development/compilers/rakudo/default.nix
new file mode 100644
index 000000000000..f30413a953a1
--- /dev/null
+++ b/pkgs/development/compilers/rakudo/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, perl, icu, jdk, git, zlib, gmp, readline
+, useStar ? false }:
+
+with stdenv.lib;
+
+let
+  rakudoNom = rec {
+    name    = "rakudo-${version}";
+    version = "2014.03.01";
+    src = fetchurl {
+      url    = "https://github.com/rakudo/rakudo/archive/${version}.tar.gz";
+      sha256 = "0pxv509431wvn0xiqd69zzx3hz0jwlwrbmzc958jgr1i2h2s2v7b";
+    };
+  };
+
+  rakudoStar = rec {
+    name    = "rakudo-star-${version}";
+    version = "2014.01";
+    src = fetchurl {
+      url    = "http://rakudo.org/downloads/star/${name}.tar.gz";
+      sha256 = "1j432wpcpvv7pk71xv1im8lwnql0rnkp25k2h8nmniw8gi9jhzh1";
+    };
+  };
+
+  rakudoPkg = if useStar then rakudoStar else rakudoNom;
+in
+stdenv.mkDerivation (rakudoPkg // {
+  buildInputs = [ perl icu jdk git zlib gmp readline ];
+  checkTarget = "test";
+  doCheck     = true;
+
+  configureScript = "perl ./Configure.pl";
+  configureFlags =
+    [ "--gen-nqp"
+      "--gen-parrot"
+      ("--backends=jvm,parrot" + (optionalString (!useStar) ",moar --gen-moar"))
+    ];
+
+  meta = {
+    description = "A Perl 6 implementation";
+    homepage    = "http://www.rakudo.org";
+    license     = stdenv.lib.licenses.artistic2;
+    platforms   = stdenv.lib.platforms.unix;
+    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce9bf517e623..6bd581c38a87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3434,6 +3434,14 @@ let
 
   rake = rubyLibs.rake;
 
+  rakudo = callPackage ../development/compilers/rakudo {
+    useStar = false;
+  };
+
+  rakudo-star = callPackage ../development/compilers/rakudo {
+    useStar = true;
+  };
+
   rubySqlite3 = callPackage ../development/ruby-modules/sqlite3 { };
 
   rubygemsFun = ruby: builderDefsPackage (import ../development/interpreters/ruby/rubygems.nix) {
