From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mwic: use makefile instead
Date: Sat, 25 Feb 2017 18:16:31 +0000
Message-ID: <23183.patch.a6f5435ef97c@nixpkgs.nixlore.dev>
In-Reply-To: <23183@nixpkgs.nixlore.dev>
References: <23183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23183/commits/a6f5435ef97c13693dbe3257cf11d07fce9c6a43
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mwic/default.nix | 23 +++++++++++++++++------
 pkgs/top-level/all-packages.nix         |  4 +++-
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/mwic/default.nix b/pkgs/applications/misc/mwic/default.nix
index c0e822514cbb..7b9b04c66c8d 100644
--- a/pkgs/applications/misc/mwic/default.nix
+++ b/pkgs/applications/misc/mwic/default.nix
@@ -1,20 +1,31 @@
-{ stdenv, fetchurl, python3Packages }:
+{ stdenv, fetchurl, pythonPackages }:
 
-python3Packages.buildPythonApplication rec {
+stdenv.mkDerivation rec {
   version = "0.7.2";
   name = "mwic-${version}";
-  namePrefix = "";
 
   src = fetchurl {
     url = "https://github.com/jwilk/mwic/releases/download/${version}/${name}.tar.gz";
     sha256 = "1linpagf0i0ggicq02fcvz4rpx7xdpy80ys49wx7fnmz7f3jc6jy";
   };
 
-  meta = {
+  makeFlags=["PREFIX=\${out}"];
+
+  nativeBuildInputs = [
+    pythonPackages.wrapPython
+  ];
+
+  propagatedBuildInputs = with pythonPackages; [ pyenchant regex ];
+
+  postFixup = ''
+    buildPythonPath "$out"
+  '';
+
+  meta = with stdenv.lib; {
     homepage = http://jwilk.net/software/mwic;
     description = "spell-checker that groups possible misspellings and shows them in their contexts";
-    license = stdenv.lib.licenses.mit;
-    maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
   };
 }
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49f3cffccd65..3d17c9ee50c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14414,7 +14414,9 @@ with pkgs;
     withSidebar = true;
   };
 
-  mwic = callPackage ../applications/misc/mwic { };
+  mwic = callPackage ../applications/misc/mwic {
+    pythonPackages = python3Packages;
+  };
 
   neomutt = callPackage ../applications/networking/mailreaders/neomutt { };
 
