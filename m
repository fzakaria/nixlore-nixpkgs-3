From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/60] nixos/taskserver: Fix type for client.{allow,deny}
Date: Tue, 05 Apr 2016 17:20:21 +0000
Message-ID: <14476.patch.33f948c88b0a@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476/commits/33f948c88b0a92a629d3e19cf06ccc12d8c9c1e7
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already document that we allow special values such as "all" and
"none", but the type doesn't represent that. So let's use an enum in
conjuction with a loeOf type so that this becomes clear.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/services/misc/taskserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 793cc2aa36bb..9cda787ae1a4 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -197,7 +197,7 @@ in {
       client = {
 
         allow = mkOption {
-          type = types.listOf types.str;
+          type = with types; loeOf (either (enum ["all" "none"]) str);
           default = [];
           example = [ "[Tt]ask [2-9]+" ];
           description = ''
@@ -220,7 +220,7 @@ in {
         };
 
         deny = mkOption {
-          type = types.listOf types.str;
+          type = with types; loeOf (either (enum ["all" "none"]) str);
           default = [];
           example = [ "[Tt]ask [2-9]+" ];
           description = ''
