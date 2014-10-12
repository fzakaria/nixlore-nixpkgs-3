From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add pure-gsl package
Date: Sun, 12 Oct 2014 12:20:52 +0000
Message-ID: <4494.patch.a8e9fbc26b6a@nixpkgs.nixlore.dev>
In-Reply-To: <4494@nixpkgs.nixlore.dev>
References: <4494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4494/commits/a8e9fbc26b6ac278c5ba13274cadb3d6480afa5a
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pure-modules/pure-gsl/builder.sh |  9 +++++++++
 .../development/pure-modules/pure-gsl/default.nix | 15 +++++++++++++++
 .../pure-modules/pure-gsl/setup-hook.sh           |  2 ++
 pkgs/top-level/all-packages.nix                   |  2 ++
 4 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/pure-modules/pure-gsl/builder.sh
 create mode 100644 pkgs/development/pure-modules/pure-gsl/default.nix
 create mode 100644 pkgs/development/pure-modules/pure-gsl/setup-hook.sh

diff --git a/pkgs/development/pure-modules/pure-gsl/builder.sh b/pkgs/development/pure-modules/pure-gsl/builder.sh
new file mode 100644
index 000000000000..a6b967cb3879
--- /dev/null
+++ b/pkgs/development/pure-modules/pure-gsl/builder.sh
@@ -0,0 +1,9 @@
+source $stdenv/setup
+
+installPhase() {
+    mkdir -p $out/lib/pure/gsl
+    install gsl.pure gsl$(pkg-config pure --variable DLL) $out/lib/pure
+    install gsl/*.pure $out/lib/pure/gsl
+}
+
+genericBuild
diff --git a/pkgs/development/pure-modules/pure-gsl/default.nix b/pkgs/development/pure-modules/pure-gsl/default.nix
new file mode 100644
index 000000000000..d92219e30aca
--- /dev/null
+++ b/pkgs/development/pure-modules/pure-gsl/default.nix
@@ -0,0 +1,15 @@
+{ stdenv, fetchurl, pure, pkgconfig, gmp, gsl, mpfr }:
+
+stdenv.mkDerivation {
+  name = "pure-gsl-0.12";
+  src = fetchurl {
+    url = https://bitbucket.org/purelang/pure-lang/downloads/pure-gsl-0.12.tar.gz;
+    md5 = "8e90a851ff4abd9cf4bf61a0acf5ddae";
+  };
+
+  buildInputs = [ pkgconfig ];
+  propagatedBuildInputs = [ pure gsl ];
+
+  builder = ./builder.sh;
+  setupHook = ./setup-hook.sh;
+}
\ No newline at end of file
diff --git a/pkgs/development/pure-modules/pure-gsl/setup-hook.sh b/pkgs/development/pure-modules/pure-gsl/setup-hook.sh
new file mode 100644
index 000000000000..efaa2211ae66
--- /dev/null
+++ b/pkgs/development/pure-modules/pure-gsl/setup-hook.sh
@@ -0,0 +1,2 @@
+addToSearchPath PURE_INCLUDE $1/lib/pure
+addToSearchPath PURE_LIBRARY $1/lib/pure
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040527676e23..776abdd3d1e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3931,6 +3931,8 @@ let
     llvm = llvm_34 ;
   };
 
+  pure-gsl = callPackage ../development/pure-modules/pure-gsl { };
+
   python = python2;
   python2 = python27;
   python3 = python34;
