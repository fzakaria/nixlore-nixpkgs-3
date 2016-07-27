From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune: init at 2016-07-26
Date: Wed, 27 Jul 2016 18:09:00 +0000
Message-ID: <17313.patch.1db375ebd95c@nixpkgs.nixlore.dev>
In-Reply-To: <17313@nixpkgs.nixlore.dev>
References: <17313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17313/commits/1db375ebd95c174b0782149588f3014c1ff25013
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune/default.nix

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
new file mode 100644
index 000000000000..d45fdc8e12d6
--- /dev/null
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, ncurses, boost, asciidoc, docbook_xsl, libxslt }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "kakoune-nightly-${version}";
+  version = "2016-07-26";
+  src = fetchFromGitHub {
+    repo = "kakoune";
+    owner = "mawww";
+    rev = "0d2c5072b083a893843e4fa87f9f702979069e14";
+    sha256 = "01qqs5yr9xvvklg3gg45lgnyh6gji28m854mi1snzvjd7fksf50n";
+  };
+  buildInputs = [ ncurses boost asciidoc docbook_xsl libxslt ];
+
+  buildPhase = ''
+    sed -ie 's#--no-xmllint#--no-xmllint --xsltproc-opts="--nonet"#g' src/Makefile
+    export PREFIX=$out
+    (cd src && make )
+  '';
+
+  installPhase = ''
+    (cd src && make install)
+  '';
+
+  meta = {
+    homepage = http://kakoune.org/;
+    description = "A vim inspired text editor";
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ vrthra ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e29f3733ec9a..71edecff992a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2178,6 +2178,8 @@ in
 
   kalibrate-rtl = callPackage ../tools/misc/kalibrate-rtl { };
 
+  kakoune = callPackage ../applications/editors/kakoune { };
+
   kbdd = callPackage ../applications/window-managers/kbdd { };
 
   kdbplus = callPackage_i686 ../applications/misc/kdbplus { };
