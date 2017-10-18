From: "Dan Haraj" <dan@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sc2-headless: add pysc2 minigame map pack
Date: Wed, 18 Oct 2017 21:16:40 +0000
Message-ID: <30552.patch.bdce7d3a04ea@nixpkgs.nixlore.dev>
In-Reply-To: <30552@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552/commits/bdce7d3a04ea3ebaebe033da13e3c6651845e45f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/sc2-headless/default.nix |  7 ++++++-
 .../science/machine-learning/sc2-headless/maps.nix    | 11 +++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/science/machine-learning/sc2-headless/maps.nix

diff --git a/pkgs/applications/science/machine-learning/sc2-headless/default.nix b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
index c06bfc04e07c..517edd0d7799 100644
--- a/pkgs/applications/science/machine-learning/sc2-headless/default.nix
+++ b/pkgs/applications/science/machine-learning/sc2-headless/default.nix
@@ -1,4 +1,5 @@
 { stdenv
+, callPackage
 , lib
 , fetchurl
 , unzip
@@ -11,7 +12,8 @@ if !licenseAccepted then throw ''
     by setting nixpkgs config option 'sc2-headless.accept_license = true;'
   ''
 else assert licenseAccepted;
-stdenv.mkDerivation rec {
+let maps = callPackage ./maps.nix {};
+in stdenv.mkDerivation rec {
   version = "3.17";
   name = "sc2-headless-${version}";
 
@@ -30,6 +32,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out
     cp -r . "$out"
     rm -r $out/Libs
+
+    cp -r "${maps.minigames}"/* "$out"/Maps/
   '';
 
   preFixup = ''
@@ -50,5 +54,6 @@ stdenv.mkDerivation rec {
       url = "https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html";
       free = false;
     };
+    maintainers = with lib.maintainers; [ danharaj ];
   };
 }
diff --git a/pkgs/applications/science/machine-learning/sc2-headless/maps.nix b/pkgs/applications/science/machine-learning/sc2-headless/maps.nix
new file mode 100644
index 000000000000..4300a0a1b385
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/sc2-headless/maps.nix
@@ -0,0 +1,11 @@
+{ fetchzip
+}:
+
+{
+  minigames = fetchzip {
+    url = "https://github.com/deepmind/pysc2/releases/download/v1.2/mini_games.zip";
+    sha256 = "19f873ilcdsf50g2v0s2zzmxil1bqncsk8nq99bzy87h0i7khkla";
+    stripRoot = false;
+  };
+
+}
