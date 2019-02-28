From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] horizon-eda: 2019-02-27 -> 2019-07-16
Date: Thu, 28 Feb 2019 00:14:57 +0000
Message-ID: <56497.patch.0d233fa7ea11@nixpkgs.nixlore.dev>
In-Reply-To: <56497@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497/commits/0d233fa7ea11ff795775f06a751b03ea9f924266
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/horizon-eda/default.nix        | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
index f595be865b68..9e487120c5b2 100644
--- a/pkgs/applications/science/electronics/horizon-eda/default.nix
+++ b/pkgs/applications/science/electronics/horizon-eda/default.nix
@@ -1,23 +1,21 @@
-{ stdenv, fetchFromGitHub, pkgconfig, sqlite, libyamlcpp, libuuid, gnome3, epoxy, librsvg, zeromq, cppzmq, glm, libgit2, curl, boost, python3, opencascade, wrapGAppsHook }:
+{ stdenv, fetchFromGitHub, pkgconfig, sqlite, libyamlcpp, libuuid, gnome3, epoxy, librsvg, zeromq, cppzmq, glm, libgit2, curl, boost, python3, opencascade, libzip, podofo, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
 	name = "horizon-eda-${version}";
-	version = "20190227";
+	version = "20190716";
 
 	src = fetchFromGitHub {
 		owner = "carrotIndustries";
 		repo = "horizon";
-		rev = "810fc8d1f59096ba3e1aac9d4b2187b1010b202a";
-		sha256 = "0qxw3vsbf9cg6b3pp3z1k2fjl8xrnjdr2gcncnr5jzd1mix6yd4y";
+		rev = "85c171a3dc29d6cab41f5effd230d1769e519b4d";
+		sha256 = "012vi91bxzbvabg6v2ldl916jg24i6pc9lpnniwq3c2pzpvlvndg";
 	};
 
-	# Version in specific format, created by: "git log -1 --pretty="format:%h %ci %s"
 	patchPhase = ''
-		mkdir .git && touch .git/HEAD && touch .git/index
-		echo "const char *gitversion = \"810fc8d 2019-02-27 00:05:27 +0100 fix some includes\";" > src/gitversion.cpp
+		echo "const char *gitversion = \"${src.rev}\";" > src/gitversion.cpp
 	'';
 
-	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 opencascade ];
+	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 libzip podofo opencascade ];
 
 	nativeBuildInputs = [ wrapGAppsHook ];
 
@@ -25,8 +23,8 @@ stdenv.mkDerivation rec {
 
 	installPhase = ''
 		mkdir -p $out/bin
-		cp horizon-eda $out/bin/
-		cp horizon-imp $out/bin/
+		cp build/horizon-eda $out/bin/
+		cp build/horizon-imp $out/bin/
 	'';
 
 	preFixup = ''
