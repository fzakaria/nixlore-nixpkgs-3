From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nixos/buildkite-agents: remove deprecated usage of types.string
Date: Mon, 09 Sep 2019 20:31:29 +0000
Message-ID: <68378.patch.be4e961d54ec@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/be4e961d54ec4c565b6ba2820cc2c10116c29b99
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildkite-agents.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 4ab7b0d44fa8..2aca4c8e2da5 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -91,7 +91,7 @@ let
             (prev: cur: let pair = builtins.split "=" cur; in
                  prev // {"${lib.head pair}" = lib.last pair; })
             {} (lib.remove [] (builtins.split "," commas)); in
-          types.coercedTo types.string commasToAttrs (types.attrsOf types.str);
+          types.coercedTo types.str commasToAttrs (types.attrsOf types.str);
         default = {};
         example = { queue = "default"; docker = "true"; ruby2 = "true"; };
         description = ''
@@ -198,7 +198,7 @@ let
       };
 
       shell = mkOption {
-        type = types.string;
+        type = types.str;
         default = "${pkgs.bash}/bin/bash -e -c";
         description = ''
           Command that buildkite-agent 3 will execute when it spawns a shell.
