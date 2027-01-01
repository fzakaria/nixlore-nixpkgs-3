From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] python3Packages.pygobject3: use finalAttrs
Date: Fri, 01 Jan 2027 18:29:55 +0000
Message-ID: <610238.patch.db9eab840c19@nixpkgs.nixlore.dev>
In-Reply-To: <610238@nixpkgs.nixlore.dev>
References: <610238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610238/commits/db9eab840c190e9fde0496e1f801de3621f66cc1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygobject/3.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 63e7d4fdb9ad..e1786a3ec112 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -17,7 +17,7 @@
   withCairo ? true,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pygobject";
   version = "3.58.1";
 
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   pyproject = false;
 
   src = fetchurl {
-    url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor version}/pygobject-${version}.tar.gz";
+    url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor finalAttrs.version}/pygobject-${finalAttrs.version}.tar.gz";
     hash = "sha256-TIBZit4X+6p3mOAaJdC/Kc4Ql0B4YCagdMXGK7PnnSM=";
   };
 
@@ -88,4 +88,4 @@ buildPythonPackage rec {
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
   };
-}
+})
