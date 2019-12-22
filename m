From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aspell: split outputs
Date: Sun, 22 Dec 2019 08:59:52 +0000
Message-ID: <76166.patch.cd891d1b771c@nixpkgs.nixlore.dev>
In-Reply-To: <76166@nixpkgs.nixlore.dev>
References: <76166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76166/commits/cd891d1b771c44c624074af46b6a5f953613ad86
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/default.nix | 15 ++++++++-------
 pkgs/top-level/perl-packages.nix              |  5 ++---
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
index ad0f910dcbf6..95353c75ca52 100644
--- a/pkgs/development/libraries/aspell/default.nix
+++ b/pkgs/development/libraries/aspell/default.nix
@@ -30,20 +30,21 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ perl ];
 
+  outputs = [ "bin" "out" "man" "dev" "lib" ];
+
   doCheck = true;
+  enableParallelBuilding = true;
 
-  preConfigure = ''
-    configureFlagsArray=(
-      --enable-pkglibdir=$out/lib/aspell
-      --enable-pkgdatadir=$out/lib/aspell
-    );
-  '';
+  configureFlags = [
+    "--enable-pkglibdir=${placeholder "lib"}/lib/aspell"
+    "--enable-pkgdatadir=${placeholder "lib"}/lib/aspell"
+  ];
 
   # Include u-deva.cmap and u-deva.cset in the aspell package
   # to avoid conflict between 'mr' and 'hi' dictionaries as they
   # both include those files.
   postInstall = ''
-    cp ${devaMapsSource}/u-deva.{cmap,cset} $out/lib/aspell/
+    cp ${devaMapsSource}/u-deva.{cmap,cset} $lib/lib/aspell/
   '';
 
   meta = {
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a9571032053f..bb0c745c3fe6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18747,10 +18747,9 @@ let
       url = mirror://cpan/authors/id/H/HA/HANK/Text-Aspell-0.09.tar.gz;
       sha256 = "0r9g31rd55934mp6n45b96g934ck4qns8x9i7qckn9wfy44k5sib";
     };
-    propagatedBuildInputs = [ pkgs.aspell ];
+    buildInputs = [ pkgs.aspell ];
     ASPELL_CONF = "dict-dir ${pkgs.aspellDicts.en}/lib/aspell";
-    NIX_CFLAGS_COMPILE = "-I${pkgs.aspell}/include";
-    NIX_CFLAGS_LINK = "-L${pkgs.aspell}/lib -laspell";
+    NIX_CFLAGS_LINK = "-laspell";
   };
 
   TextAutoformat = buildPerlPackage {
