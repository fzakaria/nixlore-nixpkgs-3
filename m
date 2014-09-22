From: "Paul Koerbitz" <paul.koerbitz@theppro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add gforth to development/compilers
Date: Mon, 22 Sep 2014 13:16:51 +0000
Message-ID: <4205.patch.27f6d7cdc2c6@nixpkgs.nixlore.dev>
In-Reply-To: <4205@nixpkgs.nixlore.dev>
References: <4205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4205/commits/27f6d7cdc2c66a4b0dda46d84d318bee17ba16f9
X-GitHub-Login: paulkoerbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gforth/default.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/compilers/gforth/default.nix

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
new file mode 100644
index 000000000000..d710f6729956
--- /dev/null
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -0,0 +1,10 @@
+{ stdenv, fetchurl, m4 }:
+
+stdenv.mkDerivation rec {
+  name = "gforth-0.7.3";
+  src = fetchurl {
+    url = "http://ftp.gnu.org/gnu/gforth/gforth-0.7.3.tar.gz";
+    sha256 = "1c1bahc9ypmca8rv2dijiqbangm1d9av286904yw48ph7ciz4qig";
+  };
+  buildInputs = [ m4 ];
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbd04a472370..59e3351f8013 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3067,6 +3067,8 @@ let
   };
   gcc-arm-embedded = gcc-arm-embedded-4_8;
 
+  gforth = callPackage ../development/compilers/gforth {};
+
   # Haskell and GHC
 
   # Import Haskell infrastructure.
