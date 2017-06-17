From: "Judson" <nyarly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Much of cockroach working.
Date: Sat, 17 Jun 2017 22:04:25 +0000
Message-ID: <26679.patch.744d257f059b@nixpkgs.nixlore.dev>
In-Reply-To: <26679@nixpkgs.nixlore.dev>
References: <26679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26679/commits/744d257f059b8f2e09ea6fd2a953a271459bc2a1
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/default.nix  | 30 ++++++++++++++---------
 pkgs/servers/sql/cockroachdb/gopath.patch | 13 ++++++++++
 pkgs/top-level/all-packages.nix           |  1 +
 3 files changed, 33 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/servers/sql/cockroachdb/gopath.patch

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 980f3943f2fd..bd87639d2e53 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -1,12 +1,9 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, gcc, jemalloc, protobuf }:
+{ stdenv, fetchFromGitHub, gcc, jemalloc, protobuf, go, which, cmake, git }:
 
-buildGoPackage rec {
+stdenv.mkDerivation rec {
   name = "cockroach-${version}";
   version = "v1.0.2";
 
-  goPackagePath = "github.com/cockroachdb/cockroach";
-  subPackages = [ "." ];
-
   src = fetchFromGitHub {
     name = "cockroach-${version}-src";
     owner = "cockroachdb";
@@ -16,14 +13,25 @@ buildGoPackage rec {
     fetchSubmodules = true;
   };
 
-  buildFlagsArray = ''
-    -ldflags=
-      -X github.com/cockroachdb/cockroach/build.tag=${version}
-  '';
+  buildInputs = [ gcc jemalloc protobuf go which cmake git ];
 
-  buildInputs = [ gcc jemalloc protobuf ];
+  patches = [./gopath.patch];
 
-  goDeps = ./deps.nix;
+  postUnpack = ''
+    mkdir src pkg
+    chmod -R u+w src
+    chmod -R u+w cockroach-${version}-src
+    mv cockroach-${version}-src src
+    chmod -R u+w src/cockroach-${version}-src
+  '';
+  sourceRoot = "./src/cockroach-${version}-src";
+  dontMakeSourcesWritable = true;
+
+  buildPhase = ''
+    export GOPATH=$NIX_BUILD_TOP
+    make build
+  '';
+  dontUseCmakeConfigure = true;
 
   meta = with stdenv.lib; {
     homepage = https://www.cockroachlabs.com;
diff --git a/pkgs/servers/sql/cockroachdb/gopath.patch b/pkgs/servers/sql/cockroachdb/gopath.patch
new file mode 100644
index 000000000000..5501a80a4f68
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/gopath.patch
@@ -0,0 +1,13 @@
+diff --git a/build/common.mk b/build/common.mk
+index ac8fb0841..97ea9bc4f 100644
+--- a/build/common.mk
++++ b/build/common.mk
+@@ -32,7 +32,7 @@ PKG_ROOT := $(REPO_ROOT)/pkg
+ UI_ROOT  := $(PKG_ROOT)/ui
+
+ # Ensure we have an unambiguous GOPATH.
+-export GOPATH := $(realpath $(ORG_ROOT)/../../..)
++#export GOPATH := $(realpath $(ORG_ROOT)/../../..)
+ #                                       ^  ^  ^~ GOPATH
+ #                                       |  |~ GOPATH/src
+ #                                       |~ GOPATH/src/github.com
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d62da98fad7..88a6d4dc8bb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11545,6 +11545,7 @@ with pkgs;
   cockroachdb = callPackage ../servers/sql/cockroachdb {
     gcc = gcc6; # needs gcc 6.0 and above
     protobuf = protobuf3_2;
+    git = gitMinimal;
   };
 
   conky = callPackage ../os-specific/linux/conky ({
