From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] anki: fix build
Date: Sun, 27 Oct 2019 10:49:58 +0000
Message-ID: <72074.patch.81f4dfaac696@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/81f4dfaac6965c800e7217417e53afcbbb7f72da
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index c1ba8851f5c4..92cf072b2d64 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -47,7 +47,6 @@ let
         rev = rev-manual;
         sha256 = sha256-manual;
       };
-      phases = [ "unpackPhase" "patchPhase" "buildPhase" ];
       nativeBuildInputs = [ asciidoc ];
       patchPhase = ''
         # rsync isnt needed
@@ -67,6 +66,7 @@ let
             -i *.txt
         mkdir -p $out/share/doc/anki/html
       '';
+      dontInstall = true; # happens in buildPhase
     };
 
 in
@@ -91,13 +91,13 @@ buildPythonApplication rec {
       markdown jsonschema setuptools
     ]
       ++ lib.optional plotsSupport matplotlib
-      ++ lib.optional stdenv.isDarwin [ CoreAudio ]
+      ++ lib.optional stdenv.isDarwin CoreAudio
       ;
 
     checkInputs = [ pytest glibcLocales nose ];
 
     nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
-    buildInputs = [ lame mplayer libpulseaudio  ];
+    buildInputs = [ lame mplayer libpulseaudio ];
 
     patches = [
       # Disable updated version check.
