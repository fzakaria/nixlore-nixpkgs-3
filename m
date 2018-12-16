From: "Amar1729" <amar.paul16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] initial commit for infer (java analyzer working on mac)
Date: Sun, 16 Dec 2018 21:23:55 +0000
Message-ID: <52408.patch.43cc143e9d11@nixpkgs.nixlore.dev>
In-Reply-To: <52408@nixpkgs.nixlore.dev>
References: <52408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52408/commits/43cc143e9d1192ef420fa23dc07f47a63217ccc9
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/infer/FailingTest.java     | 12 +++
 .../tools/analysis/infer/PassingTest.java     | 12 +++
 .../tools/analysis/infer/default.nix          | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 112 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/infer/FailingTest.java
 create mode 100644 pkgs/development/tools/analysis/infer/PassingTest.java
 create mode 100644 pkgs/development/tools/analysis/infer/default.nix

diff --git a/pkgs/development/tools/analysis/infer/FailingTest.java b/pkgs/development/tools/analysis/infer/FailingTest.java
new file mode 100644
index 000000000000..4f6f15c1cfac
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer/FailingTest.java
@@ -0,0 +1,12 @@
+class FailingTest {
+  String mayReturnNull(int i) {
+    if (i > 0) {
+      return "Hello, Infer!";
+    }
+    return null;
+  }
+  int mayCauseNPE() {
+    String s = mayReturnNull(0);
+    return s.length();
+  }
+}
diff --git a/pkgs/development/tools/analysis/infer/PassingTest.java b/pkgs/development/tools/analysis/infer/PassingTest.java
new file mode 100644
index 000000000000..4d43ee573df3
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer/PassingTest.java
@@ -0,0 +1,12 @@
+class PassingTest {
+  String mayReturnNull(int i) {
+    if (i > 0) {
+      return "Hello, Infer!";
+    }
+    return null;
+  }
+  int mayCauseNPE() {
+    String s = mayReturnNull(0);
+    return s == null ? 0 : s.length();
+  }
+}
diff --git a/pkgs/development/tools/analysis/infer/default.nix b/pkgs/development/tools/analysis/infer/default.nix
new file mode 100644
index 000000000000..5c966d329512
--- /dev/null
+++ b/pkgs/development/tools/analysis/infer/default.nix
@@ -0,0 +1,86 @@
+{ stdenv, fetchFromGitHub,
+autoconf, automake, clang_5, cmake, git, gnum4, libtool, ocaml, opam_1_2, openjdk, perl, pkgconfig, python2, rsync, sqlite, which, zlib, }:
+
+stdenv.mkDerivation rec {
+  pname = "infer";
+  version = "0.15.0";
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "facebook";
+    repo = "infer";
+    #tag = "v0.15.0";
+    rev = "8bda23fadcc51c6ed38a4c3a75be25a266e8f7b4";
+    sha256 = "1fzm5s0cwah6jk37rrb9dsrfd61f2ird3av0imspyi4qyp6pyrm6";
+  };
+
+  case_fail = ./FailingTest.java;
+  case_pass = ./PassingTest.java;
+
+  dontUseCmakeConfigure = true;
+  doCheck = false;
+
+  depsBuildBuild = [ gnum4 git which ];
+
+  #nativeBuildInputs = [ ];
+  buildInputs = [
+    autoconf
+    automake
+    # clang or gcc on linux for c/c obj analysis
+    #clang_5
+    # on mac for c/c obj analysis
+    cmake
+    # only for java analysis:
+    openjdk
+    ocaml
+    opam_1_2
+    perl
+    pkgconfig
+    python2
+    # only on mac?
+    sqlite
+    zlib
+  ];
+
+  postUnpack = ''
+    # make sure we can git clone stuff (opam pin add -k git)
+    export GIT_SSL_NO_VERIFY=true
+
+    export OPAMROOT=$out/opam
+    export OCAML_VERSION='4.06.1+flambda'
+    export INFER_OPAM_SWITCH=infer-$OCAML_VERSION
+
+    mkdir -p $OPAMROOT
+    opam init --no-setup
+    opam switch set $INFER_OPAM_SWITCH --alias-of $OCAML_VERSION
+
+    eval $(SHELL=bash opam config env --switch=$INFER_OPAM_SWITCH)
+
+    # install opam deps
+    opam pin add -k git lock 'https://github.com/rgrinberg/opam-lock'
+    opam lock --install < $src/opam.lock
+  '';
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [ "--disable-c-analyzers" ];
+
+  buildPhase = "";
+  installPhase = ''make install'';
+
+  postInstall = ''
+    #$out/bin/infer --fail-on-issue -- javac ${case_fail}
+    #$out/bin/infer --fail-on-issue -- javac ${case_pass}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "";
+    longDescription = ''
+    '';
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ amar1729 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64ef63f55ab8..1e0f3c1f8c77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8461,6 +8461,8 @@ in
 
   cppcheck = callPackage ../development/tools/analysis/cppcheck { };
 
+  infer = callPackage ../development/tools/analysis/infer { };
+
   cpplint = callPackage ../development/tools/analysis/cpplint { };
 
   cquery = callPackage ../development/tools/misc/cquery {
