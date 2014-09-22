From: "Richard Barrell" <rchrd@brrll.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Tidy: gparted and gsmartcontrol are not games.
Date: Mon, 22 Sep 2014 16:37:12 +0000
Message-ID: <4209.patch.dd57adfb7cc4@nixpkgs.nixlore.dev>
In-Reply-To: <4209@nixpkgs.nixlore.dev>
References: <4209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4209/commits/dd57adfb7cc426c02bc001be83e977ddc0e13e1d
X-GitHub-Login: RichardBarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbd04a472370..b60a72769452 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1232,6 +1232,8 @@ let
 
   gource = callPackage ../applications/version-management/gource {};
 
+  gparted = callPackage ../tools/misc/gparted { };
+
   gpodder = callPackage ../applications/audio/gpodder { };
 
   gptfdisk = callPackage ../tools/system/gptfdisk { };
@@ -1276,6 +1278,10 @@ let
 
   grub2_zfs = grub2.override { zfsSupport = true; };
 
+  gsmartcontrol = callPackage ../tools/misc/gsmartcontrol {
+    inherit (gnome) libglademm;
+  };
+
   gssdp = callPackage ../development/libraries/gssdp {
     inherit (gnome) libsoup;
   };
@@ -10756,12 +10762,6 @@ let
 
   gnugo = callPackage ../games/gnugo { };
 
-  gparted = callPackage ../tools/misc/gparted { };
-
-  gsmartcontrol = callPackage ../tools/misc/gsmartcontrol {
-    inherit (gnome) libglademm;
-  };
-
   gtypist = callPackage ../games/gtypist { };
 
   hexen = callPackage ../games/hexen { };
