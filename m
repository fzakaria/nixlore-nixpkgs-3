From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nitpicks, set dotlambda as maintainer
Date: Tue, 07 Aug 2018 05:23:04 +0000
Message-ID: <44589.patch.8ad8524e2e9e@nixpkgs.nixlore.dev>
In-Reply-To: <44589@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589/commits/8ad8524e2e9eeb35d489286db2a0c467c803b8b2
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sync/rclone/browser.nix            | 15 +++++++++------
 pkgs/top-level/all-packages.nix                   |  2 +-
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
index 0ab6145749e6..4325c8ea88ae 100644
--- a/pkgs/applications/networking/sync/rclone/browser.nix
+++ b/pkgs/applications/networking/sync/rclone/browser.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, qt5,cmake  }:
+{ stdenv, fetchFromGitHub, cmake, qtbase }:
 
 stdenv.mkDerivation rec {
   name = "rclone-browser-${version}";
@@ -7,16 +7,19 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "mmozeiko";
     repo = "RcloneBrowser";
-    rev = "${version}";
+    rev = version;
     sha256 = "1ldradd5c606mfkh46y4mhcvf9kbjhamw0gahksp9w43h5dh3ir7";
   };
-  
-  buildInputs = [ qt5.qtbase cmake ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ qtbase ];
+
   meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
     description = "Graphical Frontend to Rclone written in Qt";
-    homepage = https://github.com/mmozeiko/RcloneBrowser;
     license = licenses.unlicense;
     platforms = platforms.linux;
-    maintainers = [];
+    maintainers = with maintainers; [ dotlambda ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61e0d141232d..e8084422c0ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18130,7 +18130,7 @@ with pkgs;
 
   rclone = callPackage ../applications/networking/sync/rclone { };
 
-  rclone-browser = callPackage ../applications/networking/sync/rclone/browser.nix { };
+  rclone-browser = libsForQt5.callPackage ../applications/networking/sync/rclone/browser.nix { };
   
   rcs = callPackage ../applications/version-management/rcs { };
 
