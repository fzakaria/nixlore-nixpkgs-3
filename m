From: "Drakonis" <khronosforce@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update with PR changes
Date: Tue, 07 Aug 2018 05:23:01 +0000
Message-ID: <44589.patch.09e3c0536e62@nixpkgs.nixlore.dev>
In-Reply-To: <44589@nixpkgs.nixlore.dev>
References: <44589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44589/commits/09e3c0536e6280f45c7b2cffb63d2a020f9f17c3
X-GitHub-Login: Drakonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rclone/browser.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
index af359d867940..8c93c1f6e93b 100644
--- a/pkgs/applications/networking/sync/rclone/browser.nix
+++ b/pkgs/applications/networking/sync/rclone/browser.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub , rclone, qt5,cmake  }:
+{ stdenv, fetchFromGitHub, qt5,cmake  }:
 
 stdenv.mkDerivation rec {
   name = "rclone-browser-${version}";
@@ -10,11 +10,12 @@ stdenv.mkDerivation rec {
     rev = "${version}";
     sha256 = "1ldradd5c606mfkh46y4mhcvf9kbjhamw0gahksp9w43h5dh3ir7";
   };
+  
   buildInputs = [ qt5.qtbase cmake ];
   meta = with stdenv.lib; {
     description = "Graphical Frontend to Rclone written in Qt";
     homepage = https://github.com/mmozeiko/RcloneBrowser;
     license = licenses.unlicense;
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
