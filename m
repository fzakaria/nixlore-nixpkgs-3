From: "Tyler Slabinski" <tslabinski@hyannisportresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restya-board: Fix phpfpm.pools option
Date: Mon, 17 Jun 2019 15:30:11 +0000
Message-ID: <63339.patch.120cf906a6af@nixpkgs.nixlore.dev>
In-Reply-To: <63339@nixpkgs.nixlore.dev>
References: <63339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63339/commits/120cf906a6afc008f8f122f5985ad73df27bb58e
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/restya-board.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/restya-board.nix b/nixos/modules/services/web-apps/restya-board.nix
index 2e5e0ea6622d..b200a89260ac 100644
--- a/nixos/modules/services/web-apps/restya-board.nix
+++ b/nixos/modules/services/web-apps/restya-board.nix
@@ -178,7 +178,7 @@ in
 
   config = mkIf cfg.enable {
 
-    services.phpfpm.poolConfigs = {
+    services.phpfpm.pools = {
       "${poolName}" = {
         listen = phpfpmSocketName;
         phpOptions = ''
