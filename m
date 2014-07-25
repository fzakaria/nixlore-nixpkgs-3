From: "Sebastian Korten" <Sebastian.Korten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ag (The Silver Searcher): Initial installation script
Date: Fri, 25 Jul 2014 08:23:57 +0000
Message-ID: <3366.patch.2fd4daf5d11d@nixpkgs.nixlore.dev>
In-Reply-To: <3366@nixpkgs.nixlore.dev>
References: <3366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3366/commits/2fd4daf5d11dbec9c141575211e288727158b23c
X-GitHub-Login: FlashKorten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ag/default.nix  | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/tools/misc/ag/default.nix

diff --git a/pkgs/tools/misc/ag/default.nix b/pkgs/tools/misc/ag/default.nix
new file mode 100644
index 000000000000..80b537e5582b
--- /dev/null
+++ b/pkgs/tools/misc/ag/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, unzip, autoconf, automake, pcre, pkgconfig, xz}:
+
+stdenv.mkDerivation rec {
+  name = "ag-${version}";
+  version = "0.23.0";
+
+  src = fetchurl {
+    url = "https://github.com/ggreer/the_silver_searcher/archive/${version}.zip";
+    sha256 = "e1447d87328284b1a3e4f86ca412171e22dba665657504696596a6216394469e";
+  };
+
+  buildInputs = [ unzip autoconf automake pcre pkgconfig xz ];
+
+  configureScript="./build.sh";
+
+  meta = {
+    homepage = "https://github.com/ggreer/the_silver_searcher";
+    description = "The Silver Searcher is a highspeed replacement for 'ack' (which is a replacement for grep)";
+    license = stdenv.lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edac4ef03623..97cbdf77cf6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -643,6 +643,8 @@ let
 
   mcelog = callPackage ../os-specific/linux/mcelog { };
 
+  ag = callPackage ../tools/misc/ag { };
+
   apparix = callPackage ../tools/misc/apparix { };
 
   appdata-tools = callPackage ../tools/misc/appdata-tools { };
