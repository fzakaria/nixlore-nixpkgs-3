From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] spotify: init darwin derivation
Date: Thu, 24 Nov 2016 00:46:17 +0000
Message-ID: <20670.patch.e8ce3fc510f2@nixpkgs.nixlore.dev>
In-Reply-To: <20670@nixpkgs.nixlore.dev>
References: <20670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20670/commits/e8ce3fc510f2d20b65e5e465f5989959c74dc90d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/darwin.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            | 11 +++++----
 2 files changed, 34 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/applications/audio/spotify/darwin.nix

diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
new file mode 100644
index 000000000000..9ee871fc34a1
--- /dev/null
+++ b/pkgs/applications/audio/spotify/darwin.nix
@@ -0,0 +1,28 @@
+{ fetchurl, stdenv, lib, undmg }:
+
+stdenv.mkDerivation rec {
+  version = "1.0.42.151.g19de0aa6";
+  name = "spotify-mac";
+
+  src = fetchurl {
+    url = "http://download.spotify.com/Spotify.dmg";
+    sha256 = "0fxfibw465mm7p90da53n1ss7hxjk9vp2dfg56wamzyag77xxpqx";
+  };
+
+  nativeBuildInputs = [ undmg ];
+
+  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/Applications
+    cp -r . $out/Applications/Spotify.app
+  '';
+
+  meta = with lib; {
+    homepage = https://www.spotify.com/;
+    description = "Play music from the Spotify music service";
+    license = stdenv.lib.licenses.unfree;
+    maintainers = with stdenv.lib.maintainers; [ matthewbauer ];
+    platforms = platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c48c05895f7..f36d8bcd4136 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14627,11 +14627,12 @@ in
     ffmpeg = ffmpeg_2;
   };
 
-  spotify = callPackage ../applications/audio/spotify {
-    inherit (gnome2) GConf;
-    libgcrypt = libgcrypt_1_5;
-    libpng = libpng12;
-  };
+  spotify = if stdenv.isDarwin then callPackage ../applications/audio/spotify/darwin.nix {}
+    else callPackage ../applications/audio/spotify {
+      inherit (gnome2) GConf;
+      libgcrypt = libgcrypt_1_5;
+      libpng = libpng12;
+    };
 
   libspotify = callPackage ../development/libraries/libspotify {
     apiKey = config.libspotify.apiKey or null;
