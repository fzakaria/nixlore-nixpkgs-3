From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/teamviewer: fix LogsDirectory
Date: Tue, 29 Dec 2026 16:09:15 +0000
Message-ID: <608987.patch.e4c46e524c49@nixpkgs.nixlore.dev>
In-Reply-To: <608987@nixpkgs.nixlore.dev>
References: <608987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608987/commits/e4c46e524c49c4bf71ce9463272468e5e35a57fe
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/monitoring/teamviewer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/teamviewer.nix b/nixos/modules/services/monitoring/teamviewer.nix
index 33fa0c79bf89..1f3288608051 100644
--- a/nixos/modules/services/monitoring/teamviewer.nix
+++ b/nixos/modules/services/monitoring/teamviewer.nix
@@ -42,7 +42,7 @@ in
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "on-abort";
         StateDirectory = "teamviewer";
-        LogDirectory = "teamviewer";
+        LogsDirectory = "teamviewer";
       };
     };
   };
