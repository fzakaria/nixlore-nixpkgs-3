From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wait for socket
Date: Tue, 26 Apr 2016 08:23:36 +0000
Message-ID: <14994.patch.70b81e03f6be@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994/commits/70b81e03f6be58d93505a1441092b7227b80a56b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 0a7e1fe7cf1e..e281b9a353f5 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -207,6 +207,7 @@ in
                 "${cfg.package}/bin/ssh-agent -D " +
                 optionalString (cfg.agentTimeout != null) ("-t ${cfg.agentTimeout} ") +
                 "-a %t/ssh-agent";
+            ExecStartPost = "/bin/sh -c 'set -eu ; while [ ! -f $SSH_AUCK_SOCK ]; do sleep 1; done'";
             StandardOutput = "null";
             Type = "simple";
             Restart = "on-failure";
