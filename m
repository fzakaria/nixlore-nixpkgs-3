From: "Brandon Dyck" <brandon@dyck.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages.specdris: 2017-11-11 -> 0.3.0
Date: Sun, 25 Feb 2018 09:51:37 +0000
Message-ID: <35532.patch.4710252a89bb@nixpkgs.nixlore.dev>
In-Reply-To: <35532@nixpkgs.nixlore.dev>
References: <35532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35532/commits/4710252a89bb2e32db0c6965d22e8990297531cd
X-GitHub-Login: brandondyck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                         |  1 +
 pkgs/development/idris-modules/specdris.nix | 11 ++++++-----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0cc8fe522a21..76ce88fbdc71 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -100,6 +100,7 @@
   bosu = "Boris Sukholitko <boriss@gmail.com>";
   bradediger = "Brad Ediger <brad@bradediger.com>";
   bramd = "Bram Duvigneau <bram@bramd.nl>";
+  brandondyck = "Brandon Dyck <brandon@dyck.us>";
   bstrik = "Berno Strik <dutchman55@gmx.com>";
   bugworm = "Roman Gerasimenko <bugworm@zoho.com>";
   bzizou = "Bruno Bzeznik <Bruno@bzizou.net>";
diff --git a/pkgs/development/idris-modules/specdris.nix b/pkgs/development/idris-modules/specdris.nix
index e20af3752371..8f1ccb919980 100644
--- a/pkgs/development/idris-modules/specdris.nix
+++ b/pkgs/development/idris-modules/specdris.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  date = "2017-11-11";
+  versionString = "0.3.0";
 in
 build-idris-package {
   name = "specdris";
-  version = date;
+  version = versionString;
 
   src = fetchgit {
     url = "https://github.com/pheymann/specdris";
-    rev = "88b80334b8e0b6601324e2410772d35022fc8eaa";
-    sha256 = "4813c4be1d4c3dd1dad35964b085f83cf9fb44b16824257c72b468d4bafd0e4f";
+    rev = "v" + versionString;
+    sha256 = "1gc717xf4i7z75aqazy5wqm7b1dqfyx5pprdypxz1h3980m67fsa";
   };
 
   idrisDeps = [ prelude base effects idris ];
@@ -26,7 +26,8 @@ build-idris-package {
   doCheck = false;
 
   meta = {
-    description = "A testing library for Idris";
+    maintainers = [ lib.maintainers.brandondyck ];
+	description = "A testing library for Idris";
     homepage = https://github.com/pheymann/specdris;
     license = lib.licenses.mit;
   };
