From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ncurses: widec libraries are suffixed with a w
Date: Tue, 14 Jan 2020 20:19:58 +0000
Message-ID: <77696.patch.0a09d5f00da7@nixpkgs.nixlore.dev>
In-Reply-To: <77696@nixpkgs.nixlore.dev>
References: <77696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77696/commits/0a09d5f00da70ae232a076c4215215d67893b243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this when patching a prebuilt version of PyPy.
---
 pkgs/development/libraries/ncurses/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
index 540ea71abfb8..3faeff157fab 100644
--- a/pkgs/development/libraries/ncurses/default.nix
+++ b/pkgs/development/libraries/ncurses/default.nix
@@ -112,18 +112,18 @@ stdenv.mkDerivation rec {
             if [ "ncurses" = "$library" ]
             then
               # make libtinfo symlinks
-              ln -svf lib''${library}$suffix.$dylibtype $out/lib/libtinfo$newsuffix.$dylibtype
-              ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/libtinfo$newsuffix.${abiVersion-extension}
+              ln -svf lib''${library}$suffix.$dylibtype $out/lib/libtinfo${if unicode then "w" else ""}$newsuffix.$dylibtype
+              ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/libtinfo${if unicode then "w" else ""}$newsuffix.${abiVersion-extension}
             fi
           fi
         done
         for statictype in a dll.a la; do
           if [ -e "$out/lib/lib''${library}$suffix.$statictype" ]; then
-            ln -svf lib''${library}$suffix.$statictype $out/lib/lib$library$newsuffix.$statictype
+            ln -svf lib''${library}$suffix.$statictype $out/lib/lib$library${if unicode then "w" else ""}$newsuffix.$statictype
             if [ "ncurses" = "$library" ]
             then
               # make libtinfo symlinks
-              ln -svf lib''${library}$suffix.$statictype $out/lib/libtinfo$newsuffix.$statictype
+              ln -svf lib''${library}$suffix.$statictype $out/lib/libtinfo${if unicode then "w" else ""}$newsuffix.$statictype
             fi
           fi
         done
