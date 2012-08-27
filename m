From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Add package: plowshare-git20120807
Date: Mon, 27 Aug 2012 09:01:23 +0000
Message-ID: <117.patch.c89a0d6c4f87@nixpkgs.nixlore.dev>
In-Reply-To: <117@nixpkgs.nixlore.dev>
References: <117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117/commits/c89a0d6c4f875fe4a3340b017b66057caec1ab6f
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plowshare/default.nix | 31 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/plowshare/default.nix

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
new file mode 100644
index 000000000000..0e7d688670fc
--- /dev/null
+++ b/pkgs/tools/misc/plowshare/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, bash }:
+
+let
+
+  v  = "20120807";
+
+in stdenv.mkDerivation {
+
+  name = "plowshare-git${v}";
+
+  src = fetchurl {
+    url = "http://plowshare.googlecode.com/files/plowshare-snapshot-git${v}.tar.gz";
+    sha256 = "0clryfssaa4rjvsy760p51ppq1275lwvhm9jh3g4mi973xv4n8si";
+  };
+
+  phases = [ "unpackPhase" "installPhase" "postInstallPhase" ];
+
+  installPhase = ''make PREFIX="$out" install'';
+
+  postInstallPhase = ''
+    find "$out" -name "*.sh" -exec \
+        sed -i "s@#!/bin/bash@#!${bash}/bin/bash@" '{}' \;
+  '';
+
+  meta = {
+    description = ''
+      A command-line download/upload tool for popular file sharing websites
+    '';
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 466be2abbacc..30d8410cad96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1295,6 +1295,8 @@ let
 
   plotutils = callPackage ../tools/graphics/plotutils { };
 
+  plowshare = callPackage ../tools/misc/plowshare { };
+
   pngcrush = callPackage ../tools/graphics/pngcrush { };
 
   pngnq = callPackage ../tools/graphics/pngnq { };
