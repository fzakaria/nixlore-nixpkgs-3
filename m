From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ckb module: update systemd service parameters to match upstream
Date: Sun, 06 May 2018 19:56:08 +0000
Message-ID: <40043.patch.8069b09d0574@nixpkgs.nixlore.dev>
In-Reply-To: <40043@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043/commits/8069b09d057489089257e4790ef5896761e3024c
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the description and restart mode to the values present
in lib/systemd/system/ckb.service within the ckb package.
---
 nixos/modules/hardware/ckb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/hardware/ckb.nix b/nixos/modules/hardware/ckb.nix
index a8e697f79391..8c0cdbd24d47 100644
--- a/nixos/modules/hardware/ckb.nix
+++ b/nixos/modules/hardware/ckb.nix
@@ -24,11 +24,11 @@ in
       environment.systemPackages = [ cfg.package ];
 
       systemd.services.ckb = {
-        description = "Corsair Keyboard Daemon";
+        description = "Corsair Keyboards and Mice Daemon";
         wantedBy = ["multi-user.target"];
         script = "${cfg.package}/bin/ckb-next-daemon";
         serviceConfig = {
-          Restart = "always";
+          Restart = "on-failure";
           StandardOutput = "syslog";
         };
       };
