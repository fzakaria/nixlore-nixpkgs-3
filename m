From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] cataclysmDDA: update README
Date: Fri, 10 Apr 2020 02:45:49 +0000
Message-ID: <84873.patch.fbf4b4f5ed4e@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873/commits/fbf4b4f5ed4ea0adc22fb7a4a7b71a49154b3bcb
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add description about `useXdgDir` flag
---
 pkgs/games/cataclysm-dda/README.md | 31 ++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/README.md b/pkgs/games/cataclysm-dda/README.md
index e8fe17a2661a..ae2ee56a010e 100644
--- a/pkgs/games/cataclysm-dda/README.md
+++ b/pkgs/games/cataclysm-dda/README.md
@@ -1,14 +1,15 @@
 # Cataclysm: Dark Days Ahead
 
-## Installation
+## How to install Cataclysm DDA
 
-To install the latest stable release of Cataclysm DDA, run
-`nix-env -f "<nixpkgs>" -iA cataclysm-dda`.
-For the curses build (build without tiles), install `cataclysmDDA.stable.curses`.
-Note: `cataclysm-dda` is an alias to `cataclysmDDA.stable.tiles`.
+To install the latest stable release of Cataclysm DDA to your profile, execute
+`nix-env -f "<nixpkgs>" -iA cataclysm-dda`. For the curses build (build
+without tiles), install `cataclysmDDA.stable.curses`. Note: `cataclysm-dda` is
+an alias to `cataclysmDDA.stable.tiles`.
 
-If you like access to a development build of your favorite git revision, override
-`cataclysm-dda-git` (or `cataclysmDDA.git.curses` if you like no tiles):
+If you like access to a development build of your favorite git revision,
+override `cataclysm-dda-git` (or `cataclysmDDA.git.curses` if you like curses
+build):
 
 ```nix
 cataclysm-dda-git.override {
@@ -24,9 +25,19 @@ The sha256 checksum can be obtained by
 nix-prefetch-url --unpack "https://github.com/CleverRaven/Cataclysm-DDA/archive/${YOUR_FAVORITE_REVISION}.tar.gz"
 ```
 
+The default configuration directory is `~/.cataclysm-dda`. If you prefer
+`$XDG_CONFIG_HOME/cataclysm-dda`, override the derivation:
+
+```nix
+cataclysm-dda.override {
+  useXdgDir = true;
+}
+```
+
 ## Customizing with mods
 
-To install the game with mods of your choice, you can use `withMods` attribute:
+To install Cataclysm DDA with mods of your choice, you can use `withMods`
+attribute:
 
 ```nix
 cataclysm-dda.withMods (mods: with mods; [
@@ -37,8 +48,8 @@ cataclysm-dda.withMods (mods: with mods; [
 All mods, soundpacks, and tilesets available in nixpkgs are found in
 `cataclysmDDA.pkgs`.
 
-To modify existing mods and/or add more mods not available in nixpkgs, you can
-do it like this way:
+Here is an example to modify existing mods and/or add more mods not available
+in nixpkgs:
 
 ```nix
 let
