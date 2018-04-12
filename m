From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/83] espeak: pin to wxGTK28
Date: Thu, 12 Apr 2018 15:55:37 +0000
Message-ID: <38858.patch.9699be1071d7@nixpkgs.nixlore.dev>
In-Reply-To: <38858@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858/commits/9699be1071d7d9991928c0f0a769aaff33e4b042
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak/edit.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/espeak/edit.nix b/pkgs/applications/audio/espeak/edit.nix
index 8d7db50fd323..7e54e9097fd5 100644
--- a/pkgs/applications/audio/espeak/edit.nix
+++ b/pkgs/applications/audio/espeak/edit.nix
@@ -1,7 +1,8 @@
-{ stdenv, fetchurl, pkgconfig, unzip, portaudio, wxGTK, sox }:
+{ stdenv, fetchurl, pkgconfig, unzip, portaudio, wxGTK28, sox }:
 
 stdenv.mkDerivation rec {
-  name = "espeakedit-1.48.03";
+  name = "espeakedit-${version}";
+  version = "1.48.03";
 
   src = fetchurl {
     url = "mirror://sourceforge/espeak/${name}.zip";
@@ -9,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ unzip portaudio wxGTK ];
+  buildInputs = [ unzip portaudio wxGTK28 ];
 
   # TODO:
   # Uhm, seems like espeakedit still wants espeak-data/ in $HOME, even thought
