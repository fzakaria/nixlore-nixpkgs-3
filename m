From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] cataclysm-dda{,-git}: name -> pname and version
Date: Fri, 10 Apr 2020 02:45:39 +0000
Message-ID: <84873.patch.d6863de058d6@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873/commits/d6863de058d61a35bef6d6c9221171ed040fc075
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/common.nix  | 2 ++
 pkgs/games/cataclysm-dda/default.nix | 1 -
 pkgs/games/cataclysm-dda/git.nix     | 2 +-
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index f904a3c0f354..bf071d62c67f 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -13,6 +13,8 @@ let
     ++ optionals stdenv.isDarwin [ Cocoa ];
 
   common = {
+    pname = "cataclysm-dda";
+
     nativeBuildInputs = [ pkgconfig ];
 
     buildInputs = cursesDeps ++ optionals tiles tilesDeps;
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index c046b0d3a2d8..490e5a45ac0c 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -10,7 +10,6 @@ in
 
 stdenv.mkDerivation (common // rec {
   version = "0.E-2";
-  name = "cataclysm-dda-${version}";
 
   src = fetchFromCleverRaven {
     rev = version;
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 8e3c3e33994f..d7b4bf4bde1d 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -10,8 +10,8 @@ let
 in
 
 stdenv.mkDerivation (common // rec {
+  pname = common.pname + "-git";
   version = "2019-11-22";
-  name = "cataclysm-dda-git-${version}";
 
   src = fetchFromCleverRaven {
     rev = "a6c8ece992bffeae3788425dd4b3b5871e66a9cd";
