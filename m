From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] check for socket
Date: Tue, 26 Apr 2016 08:23:37 +0000
Message-ID: <14994.patch.140f426efa75@nixpkgs.nixlore.dev>
In-Reply-To: <14994@nixpkgs.nixlore.dev>
References: <14994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14994/commits/140f426efa757e0d63319ab2a871240a1e9a1371
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index e281b9a353f5..b3b02e558974 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -207,7 +207,7 @@ in
                 "${cfg.package}/bin/ssh-agent -D " +
                 optionalString (cfg.agentTimeout != null) ("-t ${cfg.agentTimeout} ") +
                 "-a %t/ssh-agent";
-            ExecStartPost = "/bin/sh -c 'set -eu ; while [ ! -f $SSH_AUCK_SOCK ]; do sleep 1; done'";
+            ExecStartPost = "/bin/sh -c 'set -eu ; while [ ! -S $SSH_AUCK_SOCK ]; do sleep 1; done'";
             StandardOutput = "null";
             Type = "simple";
             Restart = "on-failure";
