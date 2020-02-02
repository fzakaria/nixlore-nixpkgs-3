From: "dkudriavtsev" <dkudriavtsev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vvvvvv: init at 2.3-git-2a514b2
Date: Sun, 02 Feb 2020 02:35:43 +0000
Message-ID: <79065.patch.abf6ee37c64e@nixpkgs.nixlore.dev>
In-Reply-To: <79065@nixpkgs.nixlore.dev>
References: <79065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79065/commits/abf6ee37c64e90b99fce88ae3241961178614ab9
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a package for VVVVVV, a platform game based on inverting gravity.
---
 pkgs/games/vvvvvv/default.nix   | 55 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/games/vvvvvv/default.nix

diff --git a/pkgs/games/vvvvvv/default.nix b/pkgs/games/vvvvvv/default.nix
new file mode 100644
index 000000000000..408094462f2e
--- /dev/null
+++ b/pkgs/games/vvvvvv/default.nix
@@ -0,0 +1,55 @@
+{ stdenv, fetchurl, fetchFromGitHub, requireFile
+, SDL2, SDL2_mixer, cmake, ninja
+, fullGame ? false }:
+
+let
+  dataZip = if fullGame then requireFile {
+    name = "data.zip";
+    sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
+    message = ''
+      In order to install VVVVVV, you must first download the game's
+      data file (data.zip) as it is not released freely.
+      Once you have downloaded the file, place it in your current
+      directory, use the following command and re-run the installation:
+      nix-prefetch-url file://\$PWD/data.zip
+    '';
+  } else fetchurl {
+    url = https://thelettervsixtim.es/makeandplay/data.zip;
+    sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";
+  };
+in stdenv.mkDerivation rec {
+  pname = "vvvvvv";
+  version = "2.3-git-2a514b2";
+
+  src = fetchFromGitHub {
+    owner = "TerryCavanagh";
+    repo = "VVVVVV";
+    rev = "90cab340f123f1a355f638c47b677c6572a514b2";
+    sha256 = "1bq7kj33pw1dwsgh0s0pqayfyhpnbvpgw2c1w9scpl5l0hkhg44p";
+  };
+
+  nativeBuildInputs = [ cmake ninja ];
+  buildInputs = [ SDL2 SDL2_mixer ];
+
+  preConfigure = ''
+    cd desktop_version
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -t $out/bin VVVVVV
+    cp ${dataZip} $out/bin/data.zip
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A platform game based on flipping gravity";
+    longDescription = ''
+      VVVVVV is a platform game all about exploring one simple mechanical
+      idea - what if you reversed gravity instead of jumping? 
+    '';
+    homepage = https://thelettervsixtim.es;
+    license = licenses.unfree;
+    maintainers = [ maintainers.dkudriavtsev ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7753238f29f..9e3848738543 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23521,6 +23521,8 @@ in
     libpng = libpng12;
   };
 
+  vvvvvv = callPackage ../games/vvvvvv { };
+
   warmux = callPackage ../games/warmux { };
 
   warsow-engine = callPackage ../games/warsow/engine.nix { };
