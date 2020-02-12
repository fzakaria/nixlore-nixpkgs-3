From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixos/oxidized: specify PID file in service
Date: Wed, 12 Feb 2020 03:02:35 +0000
Message-ID: <79886.patch.1f76a9b10354@nixpkgs.nixlore.dev>
In-Reply-To: <79886@nixpkgs.nixlore.dev>
References: <79886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79886/commits/1f76a9b1035446e0ff2aa1c6ae8edc76af2d79fa
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 727f2e9a3e1da1e6f63aaabd607c66d9adf82ce3)
---
 nixos/modules/services/admin/oxidized.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/admin/oxidized.nix b/nixos/modules/services/admin/oxidized.nix
index 39112c3970d5..5ba910d695e5 100644
--- a/nixos/modules/services/admin/oxidized.nix
+++ b/nixos/modules/services/admin/oxidized.nix
@@ -110,6 +110,7 @@ in
         Restart  = "always";
         WorkingDirectory = cfg.dataDir;
         KillSignal = "SIGKILL";
+        PIDFile = "${cfg.dataDir}.config/oxidized/pid";
       };
     };
   };
