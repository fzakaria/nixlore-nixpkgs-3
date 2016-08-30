From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ex: init at 1.1
Date: Tue, 30 Aug 2016 06:50:23 +0000
Message-ID: <18109.patch.04dda0417245@nixpkgs.nixlore.dev>
In-Reply-To: <18109@nixpkgs.nixlore.dev>
References: <18109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18109/commits/04dda04172458ed325af7ce5c25b8404a300708f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ex/1_1.nix   | 12 ++++++++++
 pkgs/applications/editors/ex/mk_ex.nix | 33 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/editors/ex/1_1.nix
 create mode 100644 pkgs/applications/editors/ex/mk_ex.nix

diff --git a/pkgs/applications/editors/ex/1_1.nix b/pkgs/applications/editors/ex/1_1.nix
new file mode 100644
index 000000000000..bf4afdcb146c
--- /dev/null
+++ b/pkgs/applications/editors/ex/1_1.nix
@@ -0,0 +1,12 @@
+{ pkgs, fetchurl, stdenv }:
+
+import ./mk_ex.nix {
+  pkgs = pkgs;
+  fetchurl = fetchurl;
+  stdenv   = stdenv;
+  version  = "1.1";
+  release  = "160706";
+  hash     = "1lccx9zxl33bmra44yphgl0pa1f3ly8yvnmf2r2bdy99j252s636";
+  desc     = "The very first version of the original vi (version 1.1 released on January 1, 1978 on 1BSD)";
+}
+
diff --git a/pkgs/applications/editors/ex/mk_ex.nix b/pkgs/applications/editors/ex/mk_ex.nix
new file mode 100644
index 000000000000..6d47ec1d7af5
--- /dev/null
+++ b/pkgs/applications/editors/ex/mk_ex.nix
@@ -0,0 +1,33 @@
+{ pkgs, fetchurl, stdenv, version, release, hash, desc }:
+
+stdenv.mkDerivation rec {
+  name = "ex-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/n-t-roff/${name}/archive/${release}.tar.gz";
+    sha256 = hash;
+  };
+
+  buildInputs = with pkgs; [ ncurses ];
+
+  configurePhase = ''
+    sed -i 's/^PREFIX.*//' Makefile.in
+    sh ./configure
+  '';
+
+  buildPhase = ''
+    PREFIX=$out make
+  '';
+
+  installPhase = ''
+    PREFIX=$out make install
+  '';
+
+  meta = {
+    description = desc;
+    license = stdenv.lib.licenses.gpl3Plus;
+    homepage = "https://github.com/n-t-roff/${name}";
+    maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfe611573512..5a0683835521 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1500,6 +1500,8 @@ in
 
   evtest = callPackage ../applications/misc/evtest { };
 
+  ex_1_1 = callPackage ../applications/editors/ex/1_1.nix { };
+
   exa = callPackage ../tools/misc/exa { };
 
   exempi = callPackage ../development/libraries/exempi { };
