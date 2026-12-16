From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pangolin: fix gerbil self-restart being polkit-denied
Date: Wed, 16 Dec 2026 22:48:50 +0000
Message-ID: <603439.patch.abd729ffe182@nixpkgs.nixlore.dev>
In-Reply-To: <603439@nixpkgs.nixlore.dev>
References: <603439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603439/commits/abd729ffe1826a0abd1df2c3ed7cfbd91005285b
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wg0-fix ExecStartPost asks systemd to restart gerbil after deleting the WireGuard interface, so gerbil
recreates wg0 with the correct configuration. The command runs as the gerbil user, so polkit denies it on
every fresh install:

> systemctl[973]: Failed to restart gerbil.service: Access denied
> gerbil.service: Control process exited, code=exited, status=4/NOPERMISSION

The failing ExecStartPost fails gerbil, which in turn fails traefik's pending start job with result 'dependency'.

Running the script with the '+' prefix executes it with full privileges, so the intended self-restart works: gerbil restarts once, cleanly, and traefik starts normally.

Assisted-by: Zed AI agent (model zai-org/GLM-5.3)
---
 nixos/modules/services/networking/pangolin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index c0f905c19342..bf80c9872fbe 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -444,7 +444,7 @@ in
             ];
             # will not work if the interface is renamed
             # https://github.com/fosrl/newt/issues/37#issuecomment-3193385911
-            ExecStartPost = lib.getExe gerbil-wg0-fix-script;
+            ExecStartPost = "+${lib.getExe gerbil-wg0-fix-script}";
           };
         };
         traefik = {
