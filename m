From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdfind: Add new package
Date: Sat, 14 Feb 2015 22:21:13 +0000
Message-ID: <6346.patch.f80ae41a7d91@nixpkgs.nixlore.dev>
In-Reply-To: <6346@nixpkgs.nixlore.dev>
References: <6346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6346/commits/f80ae41a7d9110e8a4bb339eee33c8b47148d4ac
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refined is a very fast duplicate file finder/remover/hardlinker.
---
 pkgs/tools/filesystems/rdfind/default.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  6 ++++--
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/filesystems/rdfind/default.nix

diff --git a/pkgs/tools/filesystems/rdfind/default.nix b/pkgs/tools/filesystems/rdfind/default.nix
new file mode 100644
index 000000000000..5106af489177
--- /dev/null
+++ b/pkgs/tools/filesystems/rdfind/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, nettle }:
+
+stdenv.mkDerivation rec {
+  name = "rdfind-${version}";
+  version = "1.3.4";
+
+  src = fetchurl {
+    url = "http://rdfind.pauldreik.se/${name}.tar.gz";
+    sha256 = "0zfc5whh6j5xfbxr6wvznk62qs1mkd3r7jcq72wjgnck43vv7w55";
+  };
+
+  buildInputs = [ nettle ];
+
+  meta = {
+    homepage = http://rdfind.pauldreik.se/;
+    description = "Removes or hardlinks duplicate files very swiftly";
+    license = with stdenv.lib.licenses; gpl2;
+    maintainers = with stdenv.lib.maintainers; [ wmertens ];
+    platforms = with stdenv.lib.platforms; all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e1f2be94c33..21155ba39b80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2426,6 +2426,8 @@ let
 
   rdiff-backup = callPackage ../tools/backup/rdiff-backup { };
 
+  rdfind = callPackage ../tools/filesystems/rdfind { };
+
   rdmd = callPackage ../development/compilers/rdmd { };
 
   rhash = callPackage ../tools/security/rhash { };
@@ -2479,7 +2481,7 @@ let
   rzip = callPackage ../tools/compression/rzip { };
 
   s3backer = callPackage ../tools/filesystems/s3backer { };
-  
+
   s3fs = callPackage ../tools/filesystems/s3fs { };
 
   s3cmd = callPackage ../tools/networking/s3cmd { };
@@ -8301,7 +8303,7 @@ let
   zookeeper = callPackage ../servers/zookeeper { };
 
   zookeeper_mt = callPackage ../development/libraries/zookeeper_mt { };
-  
+
   xquartz = callPackage ../servers/x11/xquartz { };
   quartz-wm = callPackage ../servers/x11/quartz-wm { stdenv = clangStdenv; };
 
