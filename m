From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] buildkite-agents: remove broken warnings, renamed modules
Date: Thu, 21 Feb 2019 16:07:22 +0000
Message-ID: <56157.patch.e68ada3bfc81@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/e68ada3bfc8142ca94526cd5f39fcc58e57b85a4
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/buildkite-agents.nix        | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
index 9422a7d0c064..61748908cd78 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agents.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agents.nix
@@ -203,14 +203,7 @@ let
           Command that buildkite-agent 3 will execute when it spawns a shell.
         '';
       };
-      warnings = mkOption { default = []; };
-};
-  imports = [
-    (mkRenamedOptionModule [ "token" ] [ "tokenPath" ])
-    (mkRenamedOptionModule [ "openssh" "privateKey" ] [ "sshKeyPath" ])
-    (mkRenamedOptionModule [ "openssh" "privateKeyPath" ] [ "sshKeyPath" ])
-    (mkRenamedOptionModule [ "meta-data"] [ "tags" ])
-  ];
+  };
 };
 
   enabledAgents = lib.filterAttrs (n: v: v.enable) cfg;
@@ -223,7 +216,6 @@ in {
       Attribute set of extra agents.
     '';
   };
-  config.warnings = mapAgents (name: cfg: cfg.warnings);
 
   config.users.users = mapAgents (name: cfg: {
     "${cfg.fullName}" =
