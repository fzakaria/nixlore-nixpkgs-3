From: "Philip Horger" <campadrenalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pnmixer: Add maintainer and fix name
Date: Sun, 24 Aug 2014 02:05:44 +0000
Message-ID: <3749.patch.c3cbf347afc6@nixpkgs.nixlore.dev>
In-Reply-To: <3749@nixpkgs.nixlore.dev>
References: <3749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3749/commits/c3cbf347afc62207839cddcf8e8b725f0b7a6661
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                  | 1 +
 pkgs/tools/audio/pnmixer/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 8c975b486f1e..8d790aeaebd4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -30,6 +30,7 @@
   bodil = "Bodil Stokke <nix@bodil.org>";
   bosu = "Boris Sukholitko <boriss@gmail.com>";
   calrama = "Moritz Maxeiner <moritz@ucworks.org>";
+  campadrenalin = "Philip Horger <campadrenalin@gmail.com>";
   cfouche = "Chaddaï Fouché <chaddai.fouche@gmail.com>";
   chaoflow = "Florian Friesdorf <flo@chaoflow.net>";
   coconnor = "Corey O'Connor <coreyoconnor@gmail.com>";
diff --git a/pkgs/tools/audio/pnmixer/default.nix b/pkgs/tools/audio/pnmixer/default.nix
index e12a0dfc8916..c32f39eec086 100644
--- a/pkgs/tools/audio/pnmixer/default.nix
+++ b/pkgs/tools/audio/pnmixer/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchgit, alsaLib, pkgconfig, gtk3, glibc, autoconf, automake, libnotify, libX11, gettext }:
 
 stdenv.mkDerivation rec {
-  name = "pa-applet";
+  name = "pnmixer";
 
   src = fetchgit {
     url = "git://github.com/nicklan/pnmixer.git";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ iElectric ];
+    maintainers = with maintainers; [ campadrenalin ];
     platforms = platforms.linux;
   };
 }
