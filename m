From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] peerflix module: use mkEnableOption
Date: Mon, 12 Sep 2016 05:54:38 +0000
Message-ID: <18526.patch.cb7a80814a65@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526/commits/cb7a80814a657514b6d8e0ac9841728fdd54f780
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/peerflix.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/torrent/peerflix.nix b/nixos/modules/services/torrent/peerflix.nix
index 38fbd3b226cd..bea5dfabf88d 100644
--- a/nixos/modules/services/torrent/peerflix.nix
+++ b/nixos/modules/services/torrent/peerflix.nix
@@ -17,11 +17,7 @@ in {
   ###### interface
 
   options.services.peerflix = {
-    enable = mkOption {
-      description = "Whether to enable peerflix service.";
-      default = false;
-      type = types.bool;
-    };
+    enable = mkEnableOption "peerflix service";
 
     stateDir = mkOption {
       description = "Peerflix state directory.";
