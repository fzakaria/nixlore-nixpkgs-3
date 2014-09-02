From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove eternityMaster
Date: Tue, 02 Sep 2014 09:05:42 +0000
Message-ID: <3935.patch.eb7dbf906779@nixpkgs.nixlore.dev>
In-Reply-To: <3935@nixpkgs.nixlore.dev>
References: <3935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3935/commits/eb7dbf90677983f7febf251c3f286a0dc7966507
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/eternity-engine/master.nix | 30 ---------------------------
 pkgs/top-level/all-packages.nix       |  1 -
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/games/eternity-engine/master.nix

diff --git a/pkgs/games/eternity-engine/master.nix b/pkgs/games/eternity-engine/master.nix
deleted file mode 100644
index 0d0f8e26b440..000000000000
--- a/pkgs/games/eternity-engine/master.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, cmake, mesa, SDL, SDL_mixer, SDL_net, fetchgit }:
-
-stdenv.mkDerivation rec {
-  name = "eternity-engine-20140902";
-  src = fetchgit {
-    url = git://github.com/team-eternity/eternity.git;
-    rev = "db21379abb33f6d92dc0e1665e527e4d49acc722";
-    sha256 = "0k54yvxqxnd60az21b734ka3myxkqb7pjmdp3klrkfwp1kl02ysc";
-  };
-
-  cmakeFlags = ''
-    -DCMAKE_BUILD_TYPE=Release
-  '';
-
-  buildInputs = [ stdenv cmake mesa SDL SDL_mixer SDL_net ];
-
-  enableParallelBuilding = true;
-
-  installPhase = ''
-  mkdir -p $out/bin
-  cp source/eternity $out/bin
-  '';
-
-  meta = {
-    homepage = http://doomworld.com/eternity;
-    description = "New school Doom port by James Haley";
-    license = stdenv.lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ MP2E ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30f43d300599..2bf19ae4bab5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -994,7 +994,6 @@ let
   ethtool = callPackage ../tools/misc/ethtool { };
 
   eternity = callPackage ../games/eternity-engine { };
-  eternityMaster = callPackage ../games/eternity-engine/master.nix { };
 
   ettercap = callPackage ../applications/networking/sniffers/ettercap { };
 
