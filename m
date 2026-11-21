From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gamemode: fix libgamemodeauto failing to load libgamemode
Date: Sat, 21 Nov 2026 12:32:05 +0000
Message-ID: <591265.patch.4cc19cb0c65c@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4cc19cb0c65caa557e0d62f30cd9cecb86a2526a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123205.WAtYz_9pFXQ96BCabh8ydze7XNLlHgJFroSPGo9d44E@z>

---
 pkgs/by-name/ga/gamemode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamemode/package.nix b/pkgs/by-name/ga/gamemode/package.nix
index f260059dde5e..f984aa2b0c96 100644
--- a/pkgs/by-name/ga/gamemode/package.nix
+++ b/pkgs/by-name/ga/gamemode/package.nix
@@ -86,10 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    # Add $lib/lib to gamemoded & gamemode-simulate-game's rpath since
+    # Add $lib/lib to the rpath of everything below since
     # they use dlopen to load libgamemode. Can't use makeWrapper since
     # it would break the security wrapper in the NixOS module.
-    for bin in "$out/bin/gamemoded" "$out/bin/gamemode-simulate-game"; do
+    for bin in "$out/bin/gamemoded" "$out/bin/gamemode-simulate-game" "$lib/lib/libgamemodeauto.so"; do
       patchelf --set-rpath "$lib/lib:$(patchelf --print-rpath "$bin")" "$bin"
     done
 
