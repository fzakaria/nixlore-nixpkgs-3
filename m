From: "pajowu" <git@ca.pajowu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsmi: move package to development/libraries, add homepage&license
Date: Tue, 02 May 2017 11:29:42 +0000
Message-ID: <25433.patch.6f430787cd6b@nixpkgs.nixlore.dev>
In-Reply-To: <25433@nixpkgs.nixlore.dev>
References: <25433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25433/commits/6f430787cd6b78904c89943509eefe49102e90c8
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsmi/default.nix | 18 ++++++++++++++++++
 pkgs/tools/misc/libsmi/default.nix            | 16 ----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 19 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/libraries/libsmi/default.nix
 delete mode 100644 pkgs/tools/misc/libsmi/default.nix

diff --git a/pkgs/development/libraries/libsmi/default.nix b/pkgs/development/libraries/libsmi/default.nix
new file mode 100644
index 000000000000..21b788efb898
--- /dev/null
+++ b/pkgs/development/libraries/libsmi/default.nix
@@ -0,0 +1,18 @@
+{ stdenv , fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "libsmi-${version}";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "https://www.ibr.cs.tu-bs.de/projects/libsmi/download/${name}.tar.gz";
+    sha256 = "1lslaxr2qcj6hf4naq5n5mparfhmswsgq4wa7zm2icqvvgdcq6pj";
+  };
+
+  meta = with stdenv.lib; {
+    description = "A Library to Access SMI MIB Information";
+    homepage = "https://www.ibr.cs.tu-bs.de/projects/libsmi/index.html";
+    license = licenses.free;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/tools/misc/libsmi/default.nix b/pkgs/tools/misc/libsmi/default.nix
deleted file mode 100644
index 6616b653f865..000000000000
--- a/pkgs/tools/misc/libsmi/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv , fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "libsmi-${version}";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "https://www.ibr.cs.tu-bs.de/projects/libsmi/download/${name}.tar.gz";
-    sha256 = "1lslaxr2qcj6hf4naq5n5mparfhmswsgq4wa7zm2icqvvgdcq6pj";
-  };
-
-  meta = with stdenv.lib; {
-    desc = "A Library to Access SMI MIB Information";
-    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fe5a4fad0d3..309a9c53eb48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2578,7 +2578,7 @@ with pkgs;
 
   libcpuid = callPackage ../tools/misc/libcpuid { };
 
-  libsmi = callPackage ../tools/misc/libsmi { };
+  libsmi = callPackage ../development/libraries/libsmi { };
 
   lesspipe = callPackage ../tools/misc/lesspipe { };
 
