From: =?utf-8?q?Chlo=C3=A9?= <rightfold+ck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adrdox: init at v1.0.0
Date: Wed, 05 Jun 2019 20:30:26 +0000
Message-ID: <62739.patch.232638475d97@nixpkgs.nixlore.dev>
In-Reply-To: <62739@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739/commits/232638475d97d4870f8721cabc3a3d6128138bdf
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a package for the adrdox documentation generator for D.
---
 maintainers/maintainer-list.nix               |  5 +++
 .../documentation/adrdox/cross-platform.patch | 13 ++++++
 .../tools/documentation/adrdox/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/tools/documentation/adrdox/cross-platform.patch
 create mode 100644 pkgs/development/tools/documentation/adrdox/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9dc8319301c..a89e41b54d47 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -948,6 +948,11 @@
     github = "chiiruno";
     name = "Okina Matara";
   };
+  chloekek = {
+    email = "rightfold+ck@gmail.com";
+    github = "chloekek";
+    name = "Chloé Kekoa";
+  };
   choochootrain = {
     email = "hurshal@imap.cc";
     github = "choochootrain";
diff --git a/pkgs/development/tools/documentation/adrdox/cross-platform.patch b/pkgs/development/tools/documentation/adrdox/cross-platform.patch
new file mode 100644
index 000000000000..586035a1ba5a
--- /dev/null
+++ b/pkgs/development/tools/documentation/adrdox/cross-platform.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index f54da14..912896e 100644
+--- a/Makefile
++++ b/Makefile
+@@ -2,7 +2,7 @@ LIBDPARSE=Dscanner/libdparse/src/dparse/ast.d Dscanner/libdparse/src/dparse/form
+ 
+ all:
+ 	#dmd diff.d terminal.d $(LIBDPARSE)
+-	dmd -m64 doc2.d latex.d cgi.d comment.d stemmer.d dom.d script.d jsvar.d html.d color.d -J. $(LIBDPARSE) -g # -version=std_parser_verbose 
++	dmd doc2.d latex.d cgi.d comment.d stemmer.d dom.d script.d jsvar.d html.d color.d -J. $(LIBDPARSE) -g # -version=std_parser_verbose 
+ 	#dmd -of/var/www/dpldocs.info/locate locate.d  dom.d stemmer.d  cgi -J. -version=fastcgi -m64 -debug
+ locate:
+ 	dmd -of/var/www/dpldocs.info/locate locate.d  dom.d stemmer.d  cgi -J. -version=fastcgi -m64 -debug postgres.d database.d -L-L/usr/local/pgsql/lib
diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
new file mode 100644
index 000000000000..210479a40f97
--- /dev/null
+++ b/pkgs/development/tools/documentation/adrdox/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, dmd }:
+
+stdenv.mkDerivation rec {
+  pname = "adrdox";
+  version = "v1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "adamdruppe";
+    repo = "adrdox";
+    rev = version;
+    sha256 = "1w0y158ab36385jhg6q9xjlb8cilfwimlh43q86n40l10vhn4bk9";
+  };
+
+  buildInputs = [ dmd ];
+
+  patches = [
+    # Allow building on non-64-bit systems. adrdox works fine on those
+    # platforms.
+    ./cross-platform.patch
+  ];
+
+  # We need a custom install phase because the makefile lacks an install
+  # target. If a future version of adrdox gets an install target, the custom
+  # install phase may be removed.
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/bin
+    install doc2 $out/bin
+    # doc2 expects the asset files to be in the same directory as the binary.
+    install skeleton-default.html script.js search-docs.js style.css $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Documentation generator for D";
+    homepage = "https://github.com/adamdruppe/adrdox";
+    license = licenses.boost;
+    maintainers = [ maintainers.chloekek ];
+    platforms = dmd.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 526bbfcf0355..11a768fe81e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8712,6 +8712,8 @@ in
 
   adtool = callPackage ../tools/admin/adtool { };
 
+  adrdox = callPackage ../development/tools/documentation/adrdox { };
+
   inherit (callPackage ../development/tools/alloy { })
     alloy4
     alloy5
