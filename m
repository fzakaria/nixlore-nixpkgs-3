From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Changed the hash checker to sha256 and fixed (hopefully) all-packages.nix.
Date: Sun, 06 Oct 2013 22:13:01 +0000
Message-ID: <1051.patch.3abea9036c93@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/3abea9036c9321302e940a4c083b3c4341010465
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/eventlist/default.nix | 12 +++++++-----
 pkgs/top-level/all-packages.nix                |  2 ++
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
index 26b8fabb5490..e8ab602fb56c 100644
--- a/pkgs/applications/office/eventlist/default.nix
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -1,16 +1,19 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, kdelibs }:
 
 stdenv.mkDerivation rec {
   name = "eventlist-0.6.95";
 
   src = fetchurl {
     url = "http://kde-look.org/CONTENT/content-files/107779-plasmoid-eventlist-0.6.95.tar.bz2";
-    md5 = "67531c52806eee0a6cd911265f1eb9f5";
+    sha256 = "29d3ff0b84353c2e563e05f75cd729b9e2971365eed9b8ce9b38d94f51901b94"
   };
 
   doCheck = true;
 
+  buildInputs = [ kdelibs ];
+
   meta = {
+    inherit (kdelibs.meta) platforms;
     description = "KDE Plasmoid to show events and todos on the desktop.";
     longDescription = ''
       This is a plasmoid to show the events and todos from Akonadi resources (KOrganizer, Birthdays etc.).
@@ -20,9 +23,8 @@ stdenv.mkDerivation rec {
 
       Incidences can be filtered, added, edited, deleted via context menu.
     '';
-    homepage = http://kde-look.org/content/show.php/Eventlist?content=107779;
+    homepage = "http://kde-look.org/content/show.php/Eventlist?content=107779";
     license = "GPLv3+";
 
-    platforms = stdenv.lib.platforms.all;
-  };
+	  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e3f9798d5c5..efb9aba92b91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9361,6 +9361,8 @@ let
         else
           callPackage ../applications/graphics/digikam { };
 
+      eventlist = callPackage ../applications/office/eventlist {};
+ 
       k3b = callPackage ../applications/misc/k3b { };
 
       kadu = callPackage ../applications/networking/instant-messengers/kadu { };
