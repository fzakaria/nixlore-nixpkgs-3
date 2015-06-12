From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] steam-fonts: init at 1
Date: Fri, 12 Jun 2015 01:24:16 +0000
Message-ID: <8299.patch.2286c1894d63@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299/commits/2286c1894d6307949f5248c917afba19dad940b9
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/default.nix |  1 +
 pkgs/games/steam/fonts.nix   | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/games/steam/fonts.nix

diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index c2a28a53ae6e..64f8cfe2c287 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -8,6 +8,7 @@ let
     steam-runtime-wrapped = callPackage ./runtime-wrapped.nix { };
     steam = callPackage ./steam.nix { };
     steam-chrootenv = callPackage ./chrootenv.nix { };
+    steam-fonts = callPackage ./fonts.nix { };
   };
 
 in self
diff --git a/pkgs/games/steam/fonts.nix b/pkgs/games/steam/fonts.nix
new file mode 100644
index 000000000000..dab393a86fb3
--- /dev/null
+++ b/pkgs/games/steam/fonts.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation {
+  name = "steam-fonts-1";
+
+  src = fetchurl {
+    url = https://support.steampowered.com/downloads/1974-YFKL-4947/SteamFonts.zip;
+    sha256 = "1cgygmwich5f1jhhbmbkkpnzasjl8gy36xln76n6r2gjh6awqfx0";
+  };
+
+  buildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp -r *.TTF *.ttf $out/share/fonts/truetype
+  '';
+}
