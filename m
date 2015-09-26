From: "Enrico Fasoli" <fazius2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmw: init at 0.36.1
Date: Sat, 26 Sep 2015 19:00:40 +0000
Message-ID: <10081.patch.e3538153b53e@nixpkgs.nixlore.dev>
In-Reply-To: <10081@nixpkgs.nixlore.dev>
References: <10081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10081/commits/e3538153b53efaf15c2dd5a636b8d5dca214aeb8
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openmw/default.nix   | 34 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/games/openmw/default.nix

diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
new file mode 100644
index 000000000000..29e13aa810a5
--- /dev/null
+++ b/pkgs/games/openmw/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, qt4, ogre, mygui, bullet, ffmpeg, boost, cmake, SDL2, unshield, openal, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  version = "0.36.1";
+  name = "openmw-${version}";
+
+  mygui_ = mygui.overrideDerivation (oldAttrs: {
+    name = "mygui-3.2.1";
+    version = "3.2.1";
+
+    src = fetchFromGitHub {
+      owner = "MyGUI";
+      repo = "mygui";
+      rev = "MyGUI3.2.1";
+      sha256 = "1ic4xwyh2akfpqirrbyvicc56yy2r268rzgcgx16yqb4nrldy2p0";
+    };
+  });
+
+  src = fetchFromGitHub {
+    owner = "OpenMW";
+    repo = "openmw";
+    rev = name;
+    sha256 = "0yfiilad6izmingc0nhvkvn6dpybps04xwj4k1h13ymip6awm80x";
+  };
+
+  buildInputs = [ cmake boost ffmpeg qt4 bullet mygui_ ogre SDL2 unshield openal pkgconfig ];
+
+  meta = {
+    description = "An unofficial open source engine reimplementation of the game Morrowind";
+    homepage = "http://openmw.org";
+    license = stdenv.lib.licenses.gpl3;
+  };
+  
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd04e23e6ad4..744d914bcade 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13607,6 +13607,8 @@ let
 
   oilrush = callPackage ../games/oilrush { };
 
+  openmw = callPackage ../games/openmw { };
+
   openra = callPackage ../games/openra { lua = lua5_1; };
 
   openttd = callPackage ../games/openttd {
