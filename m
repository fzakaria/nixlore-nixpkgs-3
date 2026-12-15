From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/hans: restart the server when it exits
Date: Tue, 15 Dec 2026 18:48:28 +0000
Message-ID: <602901.patch.c6a79afa7647@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/c6a79afa7647e21dc21a59aabf6a6b9d1e2d3f1d
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server now restarts 30 seconds after it exits, as the clients
already do. Before, it stayed down until restarted by hand.

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index 31b4e7f14018..6de9b27534a6 100644
--- a/nixos/modules/services/networking/hans.nix
+++ b/nixos/modules/services/networking/hans.nix
@@ -177,6 +177,10 @@ in
             (lib.escapeShellArg cfg.server.passwordFile)
             (lib.escapeShellArgs cfg.server.extraArgs)
           ];
+          serviceConfig = {
+            RestartSec = "30s";
+            Restart = "always";
+          };
         };
       };
 
