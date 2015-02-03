From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] Port gox to buildGoPackage
Date: Tue, 03 Feb 2015 17:17:00 +0000
Message-ID: <6119.patch.a594f0bcd5a1@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/a594f0bcd5a1e4a9bc36375caa5619130fa06ceb
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/gox.nix | 56 +++++++--------------------
 pkgs/top-level/go-packages.nix        | 12 ++++++
 2 files changed, 25 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/compilers/go/gox.nix b/pkgs/development/compilers/go/gox.nix
index 932c3967726c..5e0ff97eada3 100644
--- a/pkgs/development/compilers/go/gox.nix
+++ b/pkgs/development/compilers/go/gox.nix
@@ -1,49 +1,19 @@
-{ stdenv, lib, go_1_3, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
-let
-  goDeps = [
-    {
-      root = "github.com/mitchellh/gox";
-      src = fetchFromGitHub {
-        owner = "mitchellh";
-        repo = "gox";
-        rev = "c7329055e2aeb253a947e5cc876586ff4ca19199";
-        sha256 = "0zhb88jjxqn3sdc4bpzvajqvgi9igp5gk03q12gaksaxhy2wl4jy";
-      };
-    }
-    {
-      root = "github.com/mitchellh/iochan";
-      src = fetchFromGitHub {
-        owner = "mitchellh";
-        repo = "iochan";
-        rev = "b584a329b193e206025682ae6c10cdbe03b0cd77";
-        sha256 = "1fcwdhfci41ibpng2j4c1bqfng578cwzb3c00yw1lnbwwhaq9r6b";
-      };
-    }
-  ];
-  sources = stdenv.mkDerivation rec {
-    name = "go-deps";
-    buildCommand =
-      lib.concatStrings
-        (map (dep: ''
-                mkdir -p $out/src/`dirname ${dep.root}`
-                ln -s ${dep.src} $out/src/${dep.root}
-              '') goDeps);
-  };
-in
-
-stdenv.mkDerivation rec {
-  name = "gox";
+with goPackages;
 
-  src = sources;
-
-  propagatedBuildInputs = [ go_1_3 ];
+buildGoPackage rec {
+  rev = "c7329055e2aeb253a947e5cc876586ff4ca19199";
+  name = "gox-${lib.strings.substring 0 7 rev}";
+  goPackagePath = "github.com/mitchellh/gox";
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "mitchellh";
+    repo = "gox";
+    sha256 = "0zhb88jjxqn3sdc4bpzvajqvgi9igp5gk03q12gaksaxhy2wl4jy";
+  };
 
-  installPhase = ''
-    mkdir -p $out/bin
-    export GOPATH=$src
-    go build -v -o $out/bin/gox github.com/mitchellh/gox
-  '';
+  buildInputs = [ iochan ];
 
   meta = with lib; {
     description = "A simple, no-frills tool for Go cross compilation that behaves a lot like standard go build";
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index d08ebb452ed5..b347252611dd 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -216,6 +216,18 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
+  iochan = buildGoPackage rec {
+    rev = "b584a329b193e206025682ae6c10cdbe03b0cd77";
+    name = "iochan-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/mitchellh/iochan";
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "mitchellh";
+      repo = "iochan";
+      sha256 = "1fcwdhfci41ibpng2j4c1bqfng578cwzb3c00yw1lnbwwhaq9r6b";
+    };
+  };
+
   log4go = buildGoPackage rec {
     rev = "48";
     name = "log4go-${rev}";
