From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cataclysmDDA: make pkgs extensible
Date: Fri, 10 Apr 2020 02:45:43 +0000
Message-ID: <84873.patch.90c265275f2b@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873/commits/90c265275f2b0d65ce2af5710de421972cc6c1b8
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:

let
  customMods = self: super: lib.recursiveUpdate super {
    soundpack.AwesomeSounds = cataclysmDDA.buildSoundPack { ... };
  };
in
cataclysm-dda.withMods (mods: with mods.extend customMods; [
  tileset.UndeadPeople
  soundpack.AwesomeSounds
])
---
 pkgs/games/cataclysm-dda/pkgs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/default.nix b/pkgs/games/cataclysm-dda/pkgs/default.nix
index ee3f1b0f278d..6f3df09a7861 100644
--- a/pkgs/games/cataclysm-dda/pkgs/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/default.nix
@@ -13,6 +13,8 @@ let
     };
   };
 
+  pkgs' = lib.mapAttrs (_: mod: lib.filterAttrs availableForBuild mod) pkgs;
+
   availableForBuild = _: mod:
   if isNull build then
     true
@@ -22,4 +24,4 @@ let
     mod.forCurses;
 in
 
-lib.mapAttrs (_: mod: lib.filterAttrs availableForBuild mod) pkgs
+lib.makeExtensible (_: pkgs')
