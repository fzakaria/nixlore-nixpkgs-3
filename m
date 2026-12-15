From: =?utf-8?q?Friedrich_Sch=C3=B6ller?= <friedrich.schoeller@spacelike.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/hans: restart the server when it exits
Date: Tue, 15 Dec 2026 18:48:28 +0000
Message-ID: <602901.patch.82ced50e5287@nixpkgs.nixlore.dev>
In-Reply-To: <602901@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901/commits/82ced50e528738b7cf9dcc32895bbb2394c08ca6
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi 1.10.0 (claude-opus-5-5)
---
 nixos/modules/services/networking/hans.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/hans.nix b/nixos/modules/services/networking/hans.nix
index c80a5fb5933d..441b88d2552c 100644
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
 
