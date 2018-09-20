From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pokerth: 1.1.1 -> 1.1.2
Date: Thu, 20 Sep 2018 00:09:23 +0000
Message-ID: <46920.patch.f923187c2044@nixpkgs.nixlore.dev>
In-Reply-To: <46920@nixpkgs.nixlore.dev>
References: <46920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46920/commits/f923187c20447c1114902db9d8e7b12dbc5d8cf1
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokerth/default.nix  | 10 ++++++----
 pkgs/top-level/all-packages.nix |  4 +---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/pokerth/default.nix b/pkgs/games/pokerth/default.nix
index aae49eedd7c9..9a251fd4dee9 100644
--- a/pkgs/games/pokerth/default.nix
+++ b/pkgs/games/pokerth/default.nix
@@ -4,13 +4,13 @@ let boost = boost155;
 in stdenv.mkDerivation rec {
   name            = "${pname}-${version}";
   pname           = "pokerth";
-  version         = "1.1.1";
+  version         = "1.1.2";
 
   src = fetchFromGitHub {
     owner  = pname;
     repo   = pname;
-    rev    = "7f3c8a860848c16c8c2f78e3929a65a54ef4c04c";
-    sha256 = "1md3sl7pdpn3n42k75pxqbkkl19cz4699g1vdi04qpp0jxx09a2k";
+    rev    = "v${version}";
+    sha256 = "0m74jyd9h3yaly3avy65zw7r2iv5b62c2dqizbxsagjsr9a3g0cg";
   };
 
   buildInputs = [ qmake4Hook qt4 protobuf boost tinyxml2 libgcrypt sqlite gsasl curl SDL SDL_mixer libircclient ];
@@ -25,8 +25,10 @@ in stdenv.mkDerivation rec {
     for f in connectivity.pro load.pro pokerth_game.pro pokerth_server.pro
     do
       substituteInPlace $f \
-        --replace 'LIB_DIRS =' 'LIB_DIRS = ${boost.out}/lib'
+        --replace 'LIB_DIRS =' 'LIB_DIRS = ${boost.out}/lib' \
+        --replace '/opt/gsasl/' '${gsasl}/'
     done
+    substituteInPlace pokerth_server.pro --replace '$$'{PREFIX}/include/libircclient '${libircclient.dev}/include/libircclient'
   '';
 
   enableParallelBuilding = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c64ccdc34b5..452cefc9bed4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20305,9 +20305,7 @@ with pkgs;
 
   pong3d = callPackage ../games/pong3d { };
 
-  pokerth = callPackage ../games/pokerth {
-    protobuf = protobuf3_4;
-  };
+  pokerth = callPackage ../games/pokerth { };
 
   pokerth-server = pokerth.server;
 
