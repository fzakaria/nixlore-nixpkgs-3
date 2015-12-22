From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: enable playing sound files
Date: Tue, 22 Dec 2015 19:39:48 +0000
Message-ID: <11884.patch.de12417ec718@nixpkgs.nixlore.dev>
In-Reply-To: <11884@nixpkgs.nixlore.dev>
References: <11884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11884/commits/de12417ec718af4b914f544f65a15591479d82a4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index 735d260560d4..f99a8ddb4a83 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
 
     buildInputs = [ python py.wrapPython lame mplayer libpulseaudio ];
 
+    patchPhase = ''
+      substituteInPlace anki/sound.py --replace '["mplayer"]' '["${mplayer}/bin/mplayer"]'
+    '';
+
     preConfigure = ''
       substituteInPlace anki/anki \
         --replace /usr/share/ $out/share/
