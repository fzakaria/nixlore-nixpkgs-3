From: "Maksim Bronsky" <maks.bronsky@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] changes to pygame for darwin
Date: Wed, 12 Apr 2017 21:13:13 +0000
Message-ID: <24855.patch.46859ebf3f63@nixpkgs.nixlore.dev>
In-Reply-To: <24855@nixpkgs.nixlore.dev>
References: <24855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24855/commits/46859ebf3f63cdb6b7e049910360acec96334974
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
index af7b7aca93cb..a6d683740a62 100644
--- a/pkgs/development/python-modules/pygame/default.nix
+++ b/pkgs/development/python-modules/pygame/default.nix
@@ -11,10 +11,9 @@ buildPythonPackage rec {
     sha256 = "1hlydiyygl444bq5m5g8n3jsxsgrdyxlm42ipmfbw36wkf0j243m";
   };
 
-  buildInputs = [
-    SDL SDL_image SDL_mixer SDL_ttf libpng libjpeg
-    portmidi libX11 freetype
-  ];
+  buildInputs = [ SDL SDL_image SDL_mixer SDL_ttf portmidi ]
+       ++ (stdenv.lib.optionals (!stdenv.isDarwin)
+            [libpng libjpeg libX11 freetype ]);
 
   # Tests fail because of no audio device and display.
   doCheck = false;
