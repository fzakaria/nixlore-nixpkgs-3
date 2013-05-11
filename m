From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add leveldb
Date: Sat, 11 May 2013 06:53:41 +0000
Message-ID: <520.patch.3fc7f4e68fb6@nixpkgs.nixlore.dev>
In-Reply-To: <520@nixpkgs.nixlore.dev>
References: <520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520/commits/3fc7f4e68fb69e1471d8c63bd4df3725cacd7b0d
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/leveldb/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/leveldb/default.nix

diff --git a/pkgs/development/libraries/leveldb/default.nix b/pkgs/development/libraries/leveldb/default.nix
new file mode 100644
index 000000000000..12846dfbe8b5
--- /dev/null
+++ b/pkgs/development/libraries/leveldb/default.nix
@@ -0,0 +1,27 @@
+{stdenv, fetchurl}:
+
+stdenv.mkDerivation rec {
+  name = "leveldb-1.9.0";
+
+  src = fetchurl {
+    url = "https://leveldb.googlecode.com/files/${name}.tar.gz";
+    sha256 = "b2699b04e5aba8e98382c4955b94725d1f76bd0b5decd60c5628205b717a1d4f";
+  };
+
+  buildPhase = "make all db_bench";
+
+  installPhase = "
+    mkdir -p $out/lib/
+    cp libleveldb* $out/lib/
+    mkdir -p $out/include/
+    cp -r include $out/
+    mkdir -p $out/bin/
+    cp db_bench $out/lib/
+  ";
+
+  meta = {
+    homepage = "https://code.google.com/p/leveldb/";
+    description = "A fast and lightweight key/value database library by Google.";
+    license = "BSD";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e31d3042972..e49a3ed0e785 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4137,6 +4137,8 @@ let
 
   lesstif93 = callPackage ../development/libraries/lesstif-0.93 { };
 
+  leveldb = callPackage ../development/libraries/leveldb { };
+
   levmar = callPackage ../development/libraries/levmar { };
 
   leptonica = callPackage ../development/libraries/leptonica { };
