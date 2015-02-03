From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] Port go-repo-root to buildGoPackage
Date: Tue, 03 Feb 2015 17:17:02 +0000
Message-ID: <6119.patch.1c98fc7a9af6@nixpkgs.nixlore.dev>
In-Reply-To: <6119@nixpkgs.nixlore.dev>
References: <6119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6119/commits/1c98fc7a9af604764e87d7a613e50a2a2f5f4722
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/go-repo-root/default.nix       | 27 +++-----
 .../tools/misc/go-repo-root/deps.nix          | 67 -------------------
 pkgs/top-level/go-packages.nix                | 12 ++++
 3 files changed, 22 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/go-repo-root/deps.nix

diff --git a/pkgs/development/tools/misc/go-repo-root/default.nix b/pkgs/development/tools/misc/go-repo-root/default.nix
index c4eaf03a3581..16520ee0457f 100644
--- a/pkgs/development/tools/misc/go-repo-root/default.nix
+++ b/pkgs/development/tools/misc/go-repo-root/default.nix
@@ -1,28 +1,21 @@
-{ stdenv, lib, go, fetchgit, fetchhg, fetchFromGitHub }:
+{ lib, goPackages, fetchFromGitHub }:
 
 let
   version = "0.0.1";
 in
 
-with lib;
-stdenv.mkDerivation {
+with lib; with goPackages;
+buildGoPackage rec {
   name = "go-repo-root-${version}";
-
-  src = import ./deps.nix {
-    inherit stdenv lib fetchhg fetchFromGitHub;
+  goPackagePath = "github.com/cstrahan/go-repo-root";
+  src = fetchFromGitHub {
+    owner = "cstrahan";
+    repo = "go-repo-root";
+    rev = "90041e5c7dc634651549f96814a452f4e0e680f9";
+    sha256 = "1rlzp8kjv0a3dnfhyqcggny0ad648j5csr2x0siq5prahlp48mg4";
   };
 
-  buildInputs = [ go ];
-
-  buildPhase = ''
-    export GOPATH=$src
-    go build -v -o go-repo-root github.com/cstrahan/go-repo-root
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp go-repo-root $out/bin
-  '';
+  buildInputs = [ tools ];
 
   meta = with lib; {
     homepage    = "https://github.com/cstrahan/go-repo-root";
diff --git a/pkgs/development/tools/misc/go-repo-root/deps.nix b/pkgs/development/tools/misc/go-repo-root/deps.nix
deleted file mode 100644
index 585e9955ab23..000000000000
--- a/pkgs/development/tools/misc/go-repo-root/deps.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, fetchhg }:
-
-let
-  goDeps = [
-    {
-      root = "code.google.com/p/go.net";
-      src = fetchhg {
-        url = "http://code.google.com/p/go.net";
-        rev = "ad01a6fcc8a19d3a4478c836895ffe883bd2ceab";
-        sha256 = "0s0aa8hxrpggn6wwx4x591k6abvawrmhsk8ji327pgj08fdy3ahq";
-      };
-    }
-    {
-      root = "code.google.com/p/go.text";
-      src = fetchhg {
-        url = "http://code.google.com/p/go.text";
-        rev = "12288f41f508af9490f03a9780afa295c9b0a063";
-        sha256 = "17kr0h79pznb3nn5znbh1d7dinmqjwvg5iqqk4l05569q50gqwww";
-      };
-    }
-    {
-      root = "code.google.com/p/go.tools";
-      src = fetchhg {
-        url = "http://code.google.com/p/go.tools";
-        rev = "140fcaadc5860b1a014ec69fdeec807fe3b787e8";
-        sha256 = "1vgz4kxy0p56qh6pfbs2c68156hakgx4cmrci9jbg7lnrdaz4y56";
-      };
-    }
-    {
-      root = "code.google.com/p/goauth2";
-      src = fetchhg {
-        url = "http://code.google.com/p/goauth2";
-        rev = "afe77d958c701557ec5dc56f6936fcc194d15520";
-        sha256 = "0xgkgcb97hv2rvzvh21rvydq5cc83j7sdsdb1chrymq8k7l4dzc1";
-      };
-    }
-    {
-      root = "code.google.com/p/google-api-go-client";
-      src = fetchhg {
-        url = "http://code.google.com/p/google-api-go-client";
-        rev = "e1c259484b495133836706f46319f5897f1e9bf6";
-        sha256 = "051dqhjhp3bz2xp7lv9v60xlmphbxj1vyc46wg8v74yjvqvsiwzd";
-      };
-    }
-    {
-      root = "github.com/cstrahan/go-repo-root";
-      src = fetchFromGitHub {
-        owner = "cstrahan";
-        repo = "go-repo-root";
-        rev = "90041e5c7dc634651549f96814a452f4e0e680f9";
-        sha256 = "1rlzp8kjv0a3dnfhyqcggny0ad648j5csr2x0siq5prahlp48mg4";
-      };
-    }
-  ];
-
-in
-
-stdenv.mkDerivation rec {
-  name = "go-deps";
-
-  buildCommand =
-    lib.concatStrings
-      (map (dep: ''
-              mkdir -p $out/src/`dirname ${dep.root}`
-              ln -s ${dep.src} $out/src/${dep.root}
-            '') goDeps);
-}
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index b347252611dd..61e113ebefb3 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -67,6 +67,18 @@ let self = _self // overrides; _self = with self; {
     doCheck = false;
   };
 
+  tools = buildGoPackage rec {
+    rev = "140fcaadc5860b1a014ec69fdeec807fe3b787e8";
+    name = "go.tools-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "code.google.com/p/go.tools";
+    src = fetchhg {
+      inherit rev;
+      url = "http://code.google.com/p/go.tools";
+      sha256 = "1vgz4kxy0p56qh6pfbs2c68156hakgx4cmrci9jbg7lnrdaz4y56";
+    };
+    subPackages = [ "go/vcs" ];
+  };
+
   ## THIRD PARTY
 
   binarydist = buildGoPackage rec {
