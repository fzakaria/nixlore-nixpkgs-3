From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] rutorrent: fix plugin dependecies
Date: Mon, 20 Apr 2020 14:12:21 +0000
Message-ID: <85613.patch.18b1428ec8dc@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/18b1428ec8dceefce532163871da9f8f5291c152
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index 10baf15d6ac3..b640ee673d95 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -6,7 +6,7 @@ let
   cfg = config.services.rutorrent;
 
   pluginDependencies = with pkgs; {
-    _task = [ pgrep ];
+    _task = [ procps ];
     unpack = [ unzip unrar ];
     rss = [ curl ];
     mediainfo = [ mediainfo ];
