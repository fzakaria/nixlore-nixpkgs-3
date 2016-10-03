From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] factorio: Don't set argv[0]
Date: Mon, 03 Oct 2016 16:54:04 +0000
Message-ID: <19199.patch.24f2e0161d68@nixpkgs.nixlore.dev>
In-Reply-To: <19199@nixpkgs.nixlore.dev>
References: <19199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19199/commits/24f2e0161d6824e641cdbbd454456a9709e28e67
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to let its auto-restart function work, e.g. when changing the mod
setup.
---
 pkgs/games/factorio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index b7a25a29c1c9..fe01667f5318 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -114,6 +114,7 @@ let
       wrapProgram $out/bin/factorio                                \
         --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
         --run "$out/share/factorio/update-config.sh"               \
+        --argv0 "" \
         --add-flags "-c \$HOME/.factorio/config.cfg ${optionalString (mods != []) "--mod-directory=${modDir}"}"
 
         # TODO Currently, every time a mod is changed/added/removed using the
