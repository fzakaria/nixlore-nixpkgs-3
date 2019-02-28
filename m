From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] horizon: 20190716 -> 1.0.0
Date: Thu, 28 Feb 2019 00:14:58 +0000
Message-ID: <56497.patch.3107ec755bf2@nixpkgs.nixlore.dev>
In-Reply-To: <56497@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497/commits/3107ec755bf28d2bf2d49c9e2d969440b8f25f7a
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/horizon-eda/default.nix       | 24 +++++++------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
index 9e487120c5b2..5b3cecf26f31 100644
--- a/pkgs/applications/science/electronics/horizon-eda/default.nix
+++ b/pkgs/applications/science/electronics/horizon-eda/default.nix
@@ -1,23 +1,19 @@
 { stdenv, fetchFromGitHub, pkgconfig, sqlite, libyamlcpp, libuuid, gnome3, epoxy, librsvg, zeromq, cppzmq, glm, libgit2, curl, boost, python3, opencascade, libzip, podofo, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
-	name = "horizon-eda-${version}";
-	version = "20190716";
+	pname = "horizon-eda";
+	version = "1.0.0";
 
 	src = fetchFromGitHub {
-		owner = "carrotIndustries";
+		owner = "horizon-eda";
 		repo = "horizon";
-		rev = "85c171a3dc29d6cab41f5effd230d1769e519b4d";
-		sha256 = "012vi91bxzbvabg6v2ldl916jg24i6pc9lpnniwq3c2pzpvlvndg";
+		rev = "3f777bd2501b953981d64cf2054c265ce8d65c02";
+		sha256 = "1d40lfgylwl3srqazyjgw9l3n7i82xrvkjcxvpx7ddyzy1d2aqmr";
 	};
 
-	patchPhase = ''
-		echo "const char *gitversion = \"${src.rev}\";" > src/gitversion.cpp
-	'';
-
-	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 libzip podofo opencascade ];
+	buildInputs = [ sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 libzip podofo opencascade ];
 
-	nativeBuildInputs = [ wrapGAppsHook ];
+	nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
 
 	NIX_CFLAGS_COMPILE = "-I${opencascade}/include/oce";
 
@@ -27,15 +23,11 @@ stdenv.mkDerivation rec {
 		cp build/horizon-imp $out/bin/
 	'';
 
-	preFixup = ''
-		wrapProgram "$out/bin/horizon-eda" "''${gappsWrapperArgs[@]}"
-	'';
-
 	enableParallelBuilding = true;
 
 	meta = with stdenv.lib; {
 		description = "A free EDA software to develop printed circuit boards";
-		homepage = https://github.com/carrotIndustries/horizon;
+		homepage = "https://github.com/horizon-eda/horizon";
 		maintainers = with maintainers; [ luz ];
 		license = licenses.gpl3;
 		platforms = platforms.linux;
