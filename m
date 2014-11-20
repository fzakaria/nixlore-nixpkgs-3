From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] New packages: bosun and scollector
Date: Thu, 20 Nov 2014 15:07:00 +0000
Message-ID: <5064.patch.94ffb661ac0b@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064/commits/94ffb661ac0b7eb477a3095e003d1a4c92a7c485
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/bosun/default.nix    | 35 ++++++++++++++++++++
 pkgs/servers/monitoring/bosun/scollector.nix | 27 +++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 ++-
 3 files changed, 66 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/monitoring/bosun/default.nix
 create mode 100644 pkgs/servers/monitoring/bosun/scollector.nix

diff --git a/pkgs/servers/monitoring/bosun/default.nix b/pkgs/servers/monitoring/bosun/default.nix
new file mode 100644
index 000000000000..5b1fe0cd806d
--- /dev/null
+++ b/pkgs/servers/monitoring/bosun/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchgit, fetchurl, go }:
+let
+  go-fs = fetchgit {
+    url = git://github.com/rakyll/statik.git;
+    rev = "f19d7c21cd036701d42ec176b13e0946cc9591b0";
+    sha256 = "0vaa8xzkmj1dgiayg7ccrniapz4f4rhsizx2hybyc5rgmalfj9ac";
+  };
+
+in stdenv.mkDerivation rec {
+  name = "bosun-20141114233454";
+  src = fetchurl {
+    url = https://github.com/bosun-monitor/bosun/archive/20141114233453.tar.gz;
+    sha256 = "0sd4gqfclasdw3z5j67lh2i7gyxyshgakpi9bj0mb3jz3lvcz4wb";
+  };
+  buildInputs = [ go ];
+
+  sourceRoot = ".";
+
+  buildPhase = ''
+    mkdir -p src/github.com/bosun-monitor
+    mv bosun-20141114233453 src/github.com/bosun-monitor/bosun
+
+    mkdir -p src/github.com/rakyll
+    ln -s ${go-fs} src/github.com/rakyll/statik
+
+    export GOPATH=$PWD
+    go build -v -o bosun src/github.com/bosun-monitor/bosun/main.go
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bosun $out/bin
+  '';
+
+}
diff --git a/pkgs/servers/monitoring/bosun/scollector.nix b/pkgs/servers/monitoring/bosun/scollector.nix
new file mode 100644
index 000000000000..6d4414efab37
--- /dev/null
+++ b/pkgs/servers/monitoring/bosun/scollector.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, fetchurl, go }:
+let
+
+in stdenv.mkDerivation rec {
+  name = "scollector-20141119233025";
+  src = fetchurl {
+    url = https://github.com/bosun-monitor/scollector/archive/20141119233025.tar.gz;
+    sha256 = "13f7hg4mswcdl76ksx8ds3297rslsswb1hq327b3xm1wyr42k6wa";
+  };
+  buildInputs = [ go ];
+
+  sourceRoot = ".";
+
+  buildPhase = ''
+    mkdir -p src/github.com/bosun-monitor
+    mv scollector-20141119233025 src/github.com/bosun-monitor/scollector
+
+    export GOPATH=$PWD
+    go build -v -o scollector src/github.com/bosun-monitor/scollector/main.go
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp scollector $out/bin
+  '';
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86e4f6574145..f59db35e8398 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5865,7 +5865,7 @@ let
   libnatspec = callPackage ../development/libraries/libnatspec { };
 
   libndp = callPackage ../development/libraries/libndp { };
-  
+
   libnfc = callPackage ../development/libraries/libnfc { };
 
   libnfsidmap = callPackage ../development/libraries/libnfsidmap { };
@@ -7470,6 +7470,9 @@ let
 
   bird = callPackage ../servers/bird { };
 
+  bosun = callPackage ../servers/monitoring/bosun {};
+  scollector = callPackage ../servers/monitoring/bosun/scollector.nix {};
+
   couchdb = callPackage ../servers/http/couchdb {
     spidermonkey = spidermonkey_185;
     python = python27;
