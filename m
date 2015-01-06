From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'dtrx'
Date: Tue, 06 Jan 2015 21:08:33 +0000
Message-ID: <5613.patch.8b6e6e93b1a1@nixpkgs.nixlore.dev>
In-Reply-To: <5613@nixpkgs.nixlore.dev>
References: <5613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5613/commits/8b6e6e93b1a15610ad830a6755ac298b21c3db5f
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/dtrx/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/compression/dtrx/default.nix

diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
new file mode 100644
index 000000000000..0d7a0e14e7de
--- /dev/null
+++ b/pkgs/tools/compression/dtrx/default.nix
@@ -0,0 +1,19 @@
+{stdenv, fetchurl, pythonPackages}:
+
+pythonPackages.buildPythonPackage rec {
+  name = "dtrx-${version}";
+  version = "7.1";
+
+  src = fetchurl {
+    url = "http://brettcsmith.org/2007/dtrx/dtrx-${version}.tar.gz";
+    sha1 = "05cfe705a04a8b84571b0a5647cd2648720791a4";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Do The Right Extraction: A tool for taking the hassle out of extracting archives.";
+    homepage = "http://brettcsmith.org/2007/dtrx/";
+    license = licenses.gpl3Plus;
+    maintainers = [ maintainers.spwhitt ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383b5c3f171e..d8c3d590e525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -703,6 +703,8 @@ let
 
   dlx = callPackage ../misc/emulators/dlx { };
 
+  dtrx = callPackage ../tools/compression/dtrx { };
+
   duperemove = callPackage ../tools/filesystems/duperemove {
     linuxHeaders = linuxHeaders_3_14;
   };
