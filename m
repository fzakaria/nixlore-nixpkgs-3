From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: use lower mutagen version
Date: Tue, 20 Dec 2016 20:05:45 +0000
Message-ID: <21313.patch.885914a8811b@nixpkgs.nixlore.dev>
In-Reply-To: <21313@nixpkgs.nixlore.dev>
References: <21313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21313/commits/885914a8811b2593f485cba98c9783111208a745
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picard failed with missing symbols with the newer version.
---
 pkgs/applications/audio/picard/default.nix |  3 ++-
 pkgs/top-level/python-packages.nix         | 22 ++++++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index 4b789e158bbf..b47c5cc37409 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -3,6 +3,7 @@
 }:
 
 let
+  # ON UPDATE: remove mutagen_1_23 and update
   version = "1.3.2";
   pythonPackages = python2Packages;
 in pythonPackages.buildPythonApplication {
@@ -23,7 +24,7 @@ in pythonPackages.buildPythonApplication {
 
   propagatedBuildInputs = with pythonPackages; [
     pyqt4
-    mutagen
+    mutagen_1_23
     discid
   ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index da2c6ac366e9..7c42882048ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15001,6 +15001,28 @@ in {
     };
   });
 
+  # needed by picard
+  mutagen_1_23 = buildPythonPackage (rec {
+    name = "mutagen-1.23";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/m/mutagen/${name}.tar.gz";
+      sha256 = "12f70aaf5ggdzll76bhhkn64b27xy9s1acx417dbsaqnnbis8s76";
+    };
+
+    # Needed for tests only
+    buildInputs = [ pkgs.faad2 pkgs.flac pkgs.vorbis-tools pkgs.liboggz
+      pkgs.glibcLocales
+    ];
+    LC_ALL = "en_US.UTF-8";
+
+    meta = {
+      description = "Python multimedia tagging library";
+      homepage = http://code.google.com/p/mutagen;
+      license = licenses.lgpl2;
+    };
+  });
+
 
   muttils = buildPythonPackage (rec {
     name = "muttils-1.3";
