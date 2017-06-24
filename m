From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.spotipy: requests2 -> requests
Date: Sat, 24 Jun 2017 22:01:55 +0000
Message-ID: <26827.patch.4abb292f7558@nixpkgs.nixlore.dev>
In-Reply-To: <26827@nixpkgs.nixlore.dev>
References: <26827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26827/commits/4abb292f7558027f3741565b0da8262ec90f39b3
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this breaks build of #26518
---
 pkgs/development/python-modules/spotipy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipy/default.nix b/pkgs/development/python-modules/spotipy/default.nix
index 5c51b844151f..326975e71558 100644
--- a/pkgs/development/python-modules/spotipy/default.nix
+++ b/pkgs/development/python-modules/spotipy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchPypi, requests2 }:
+{ stdenv, buildPythonPackage, fetchPypi, requests }:
 
 buildPythonPackage rec {
   pname = "spotipy";
@@ -10,7 +10,7 @@ buildPythonPackage rec {
     sha256 = "1l8ya0cln936x0mx2j5ngl1xwpc0r89hs3wcvb8x8paw3d4dl1ab";
   };
 
-  propagatedBuildInputs = [ requests2 ];
+  propagatedBuildInputs = [ requests ];
 
   meta = with stdenv.lib; {
     homepage = "http://spotipy.readthedocs.org/";
