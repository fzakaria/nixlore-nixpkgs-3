From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Assume maintainership of handbrake and libmkv
Date: Sat, 03 May 2014 13:42:53 +0000
Message-ID: <2482.patch.17e0b9565742@nixpkgs.nixlore.dev>
In-Reply-To: <2482@nixpkgs.nixlore.dev>
References: <2482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2482/commits/17e0b9565742dd80b17d67a7174846f73b9f08ac
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           | 1 +
 pkgs/applications/video/handbrake/default.nix | 4 ++--
 pkgs/development/libraries/libmkv/default.nix | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index cf0743fa403a..f64b087e55df 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -91,6 +91,7 @@
   vlstill = "Vladimír Štill <xstill@fi.muni.cz>";
   winden = "Antonio Vargas Gonzalez <windenntw@gmail.com>";
   wizeman = "Ricardo M. Correia <rcorreia@wizy.org>";
+  wmertens = "Wout Mertens <Wout.Mertens@gmail.com>";
   z77z = "Marco Maggesi <maggesi@math.unifi.it>";
   zef = "Zef Hemel <zef@zef.me>";
   zimbatm = "zimbatm <zimbatm@zimbatm.com>";
diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 46380a84a7b7..34aa8ff65de8 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -91,8 +91,8 @@ stdenv.mkDerivation rec {
       provides the cli HandbrakeCLI and the GTK+ version ghb.
       The faac library is disabled if you're compiling free-only.
     '';
-    license = "GPLv2";
-    maintainers = [ "Wout Mertens <Wout.Mertens@gmail.com>" ];
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.wmertens ];
     # Not tested on anything else
     platforms = stdenv.lib.platforms.linux;
   };
diff --git a/pkgs/development/libraries/libmkv/default.nix b/pkgs/development/libraries/libmkv/default.nix
index ec5ad8f129ca..b366f399c69f 100644
--- a/pkgs/development/libraries/libmkv/default.nix
+++ b/pkgs/development/libraries/libmkv/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = https://github.com/saintdev/libmkv;
-    license = "GPLv2";
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.wmertens ];
   };
 }
