From: "John Grosen" <jmgrosen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] spotifyd: add darwin support and a comment
Date: Sun, 17 Feb 2019 00:30:24 +0000
Message-ID: <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
In-Reply-To: <55923@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923/commits/9f91b64c0ee684df20c33798bfe5de60cf139ae5
X-GitHub-Login: jmgrosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotifyd/default.nix | 11 ++++++++---
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
index 6ce124686172..7885410c6202 100644
--- a/pkgs/applications/audio/spotifyd/default.nix
+++ b/pkgs/applications/audio/spotifyd/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl
 , withALSA ? true, alsaLib ? null
 , withPulseAudio ? false, libpulseaudio ? null
+, withPortAudio ? false, portaudio ? null
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -14,6 +15,9 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0nmi33wvagmasxb59jwhlgdqlh8gfmqgwib16k1wx885qhx9yg30";
   };
 
+  # buildRustPackage currently seems to have some problems with [replace]
+  # directives in Cargo files (see #30742 and #47172), so don't use the
+  # replacement.
   cargoPatches = [ ./noavxcrypto.patch ];
 
   cargoSha256 = "09vial0psmh39j20ikmfldidl505jnpfnqa8ybszrf2pvrhszsgq";
@@ -21,15 +25,16 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [
     "--no-default-features"
     "--features"
-    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}"
+    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}"
   ];
 
   buildInputs = [ pkgconfig openssl ]
     ++ stdenv.lib.optional withALSA alsaLib
-    ++ stdenv.lib.optional withPulseAudio libpulseaudio;
+    ++ stdenv.lib.optional withPulseAudio libpulseaudio
+    ++ stdenv.lib.optional withPortAudio portaudio;
 
   meta = with stdenv.lib; {
-    description = "An open source Spotify client running as a UNIX daemon.";
+    description = "An open source Spotify client running as a UNIX daemon";
     homepage = https://github.com/Spotifyd/spotifyd;
     license = with licenses; [ gpl3 ];
     maintainers = [ maintainers.jmgrosen ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 28a56c9fc255..c603ae9997a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19415,7 +19415,9 @@ in
   };
 
   spotifyd = callPackage ../applications/audio/spotifyd {
+    withALSA = stdenv.isLinux;
     withPulseAudio = config.pulseaudio or true;
+    withPortAudio = stdenv.isDarwin;
   };
 
   libspotify = callPackage ../development/libraries/libspotify (config.libspotify or {});
