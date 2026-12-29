From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phylactery: move ConditionPathExists to unitConfig
Date: Tue, 29 Dec 2026 16:13:28 +0000
Message-ID: <608991.patch.c078ea63a6e9@nixpkgs.nixlore.dev>
In-Reply-To: <608991@nixpkgs.nixlore.dev>
References: <608991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608991/commits/c078ea63a6e96df0a5d7f2ec24ca581695ea91aa
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-apps/phylactery.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
index 49539affde6c..09892f0bbdbb 100644
--- a/nixos/modules/services/web-apps/phylactery.nix
+++ b/nixos/modules/services/web-apps/phylactery.nix
@@ -41,8 +41,9 @@ in
 
       wantedBy = [ "multi-user.target" ];
 
+      unitConfig.ConditionPathExists = cfg.library;
+
       serviceConfig = {
-        ConditionPathExists = cfg.library;
         DynamicUser = true;
         ExecStart = "${cfg.package}/bin/phylactery";
       };
