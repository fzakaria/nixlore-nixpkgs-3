From: "Karl Meakin" <Karlwfmeakin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xsession: check for env vars
Date: Wed, 27 Jun 2018 21:04:29 +0000
Message-ID: <42677.patch.5ca8c5160cb0@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677/commits/5ca8c5160cb09d86fc28253eb986ec59aecede23
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old script did not check for $XCOMPOSECACHE and $XDG_DATA_HOME
environment variables.
---
 nixos/modules/services/x11/display-managers/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 43ed21c95fee..ef11b516c6a8 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -110,12 +110,14 @@ let
 
       # Speed up application start by 50-150ms according to
       # http://kdemonkey.blogspot.nl/2008/04/magic-trick.html
-      rm -rf "$HOME/.compose-cache"
-      mkdir "$HOME/.compose-cache"
+      compose_cache="''${$XCOMPOSECACHE:-$HOME/.compose-cache}"
+      rm -rf "$compose_cache"
+      mkdir -p "$compose_cache"
 
       # Work around KDE errors when a user first logs in and
       # .local/share doesn't exist yet.
-      mkdir -p "$HOME/.local/share"
+      xdg_data_home="''${XDG_DATA_HOME:-$HOME/.local/share}"
+      mkdir -p "$xdg_data_home"
 
       unset _DID_SYSTEMD_CAT
 
