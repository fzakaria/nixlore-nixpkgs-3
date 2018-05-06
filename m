From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ckb module: use exec when starting the daemon process
Date: Sun, 06 May 2018 19:56:10 +0000
Message-ID: <40043.patch.dfdaf39ec3b5@nixpkgs.nixlore.dev>
In-Reply-To: <40043@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043/commits/dfdaf39ec3b5995e85c3783eb878b60aed893b62
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids leaving the parent shell process (the one executing the
unit script) lying around.
---
 nixos/modules/hardware/ckb-next.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
index 0316d7cf4119..7c8e0f559587 100644
--- a/nixos/modules/hardware/ckb-next.nix
+++ b/nixos/modules/hardware/ckb-next.nix
@@ -31,7 +31,7 @@ in
       systemd.services.ckb-next = {
         description = "Corsair Keyboards and Mice Daemon";
         wantedBy = ["multi-user.target"];
-        script = "${cfg.package}/bin/ckb-next-daemon";
+        script = "exec ${cfg.package}/bin/ckb-next-daemon";
         serviceConfig = {
           Restart = "on-failure";
           StandardOutput = "syslog";
