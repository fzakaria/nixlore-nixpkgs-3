From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] nixos/buildkite-agents: remove legacy tag syntax
Date: Mon, 09 Sep 2019 20:31:31 +0000
Message-ID: <68378.patch.1ea38ae98ce5@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/1ea38ae98ce503baf96ba0278711493737a27545
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module has already changed significantly anyways.
---
 .../services/continuous-integration/buildkite-agents.nix   | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 9e5900462f3a..683f04e37a99 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -86,12 +86,7 @@ let
       };
 
       tags = mkOption {
-        type = let
-          commasToAttrs = commas: builtins.foldl'
-            (prev: cur: let pair = builtins.split "=" cur; in
-                 prev // {"${lib.head pair}" = lib.last pair; })
-            {} (lib.remove [] (builtins.split "," commas)); in
-          types.coercedTo types.str commasToAttrs (types.attrsOf types.str);
+        type = (types.attrsOf types.str);
         default = {};
         example = { queue = "default"; docker = "true"; ruby2 = "true"; };
         description = ''
