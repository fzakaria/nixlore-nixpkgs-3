From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd service: enable systemd-remount-fs in containers
Date: Wed, 06 Apr 2016 03:37:04 +0000
Message-ID: <14486.patch.03f68a47490b@nixpkgs.nixlore.dev>
In-Reply-To: <14486@nixpkgs.nixlore.dev>
References: <14486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14486/commits/03f68a47490bb3bd3b7ba5544a996c3480ded1b3
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling this service in containers precludes setting custom options
for e.g., /proc.  For context, see discussion at
https://github.com/NixOS/nixpkgs/pull/14372.

All the service does is remount / and API file systems using options
found in /etc/fstab (if any are set), so there shouldn't be any
downsides to running this within a container.
---
 nixos/modules/system/boot/systemd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a3c83521c354..4505ad712cba 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -783,7 +783,6 @@ in
     systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.automount" ];
 
     # Don't bother with certain units in containers.
-    systemd.services.systemd-remount-fs.unitConfig.ConditionVirtualization = "!container";
     systemd.services.systemd-random-seed.unitConfig.ConditionVirtualization = "!container";
 
   };
