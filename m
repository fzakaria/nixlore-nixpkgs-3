From: "Aycan iRiCAN" <iricanaycan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra-module: add cfg.package to hydra-evaluator path
Date: Mon, 06 Feb 2017 19:05:40 +0000
Message-ID: <22502.patch.894efeb4ad09@nixpkgs.nixlore.dev>
In-Reply-To: <22502@nixpkgs.nixlore.dev>
References: <22502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22502/commits/894efeb4ad09924d9046f45049c2f98f2ffe55ea
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/hydra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index b1b3404add09..fa550f68b338 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -343,7 +343,7 @@ in
       { wantedBy = [ "multi-user.target" ];
         requires = [ "hydra-init.service" ];
         after = [ "hydra-init.service" "network.target" ];
-        path = [ pkgs.nettools ];
+        path = [ cfg.package pkgs.nettools ];
         environment = env;
         serviceConfig =
           { ExecStart = "@${cfg.package}/bin/hydra-evaluator hydra-evaluator";
