From: "Matthias Devlamynck" <matthias.devlamynck@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-applet-volumewin7mixer fix missing dependency
Date: Sun, 02 Feb 2020 12:40:42 +0000
Message-ID: <79088.patch.676be2c324ce@nixpkgs.nixlore.dev>
In-Reply-To: <79088@nixpkgs.nixlore.dev>
References: <79088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79088/commits/676be2c324ce095737bd3ad7cedd1fe639539bbe
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes missing dependency on specific qml elements.
---
 .../misc/plasma-applet-volumewin7mixer/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix b/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
index 3ecace18f924..3332fef1704f 100644
--- a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
+++ b/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, plasma-pa, fetchFromGitHub }:
+{ stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, plasma-pa, qt5, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "plasma-applet-volumewin7mixer";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   patches = [ ./cmake.patch ];
   postPatch = '' rm build '';
   nativeBuildInputs = [ cmake extra-cmake-modules ];
-  buildInputs = [ plasma-framework kwindowsystem plasma-pa ];
+  buildInputs = [ plasma-framework kwindowsystem plasma-pa qt5.qtmultimedia ];
 
   meta = with stdenv.lib; {
     description = "A fork of the default volume plasmoid with a Windows 7 theme (vertical sliders).";
