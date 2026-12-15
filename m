From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/hans: restart the server after a failure
Date: Tue, 15 Dec 2026 18:48:28 +0000
Message-ID: <602901.patch.527ac665ffac@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/527ac665ffac864ae23179b0b740ac2c02ea555f
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server now restarts 30 seconds after a failure, as the clients
already do. Before, it stayed down until restarted by hand.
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
 
