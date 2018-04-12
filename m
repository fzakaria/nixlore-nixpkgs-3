From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/83] cura-stable: use GTK 3.0
Date: Thu, 12 Apr 2018 15:55:51 +0000
Message-ID: <38858.patch.6581d93fcf23@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/6581d93fcf2395ad1470d9429e0982697ce61e6c
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cura/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cura/stable.nix b/pkgs/applications/misc/cura/stable.nix
index a53b001b0e98..13bfa38a3ee5 100644
--- a/pkgs/applications/misc/cura/stable.nix
+++ b/pkgs/applications/misc/cura/stable.nix
@@ -1,4 +1,4 @@
-{ stdenv, python27Packages, curaengine, makeDesktopItem, fetchurl }:
+{ stdenv, python27Packages, curaengine, makeDesktopItem, fetchurl, wrapGAppsHook }:
 let
   py = python27Packages;
   version = "15.04";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = python_deps;
 
-  buildInputs = [ curaengine py.wrapPython ];
+  buildInputs = [ curaengine py.wrapPython wrapGAppsHook ];
 
   configurePhase = "";
   buildPhase = "";
