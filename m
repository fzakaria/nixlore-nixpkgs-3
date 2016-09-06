From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: Increase startup timeout
Date: Tue, 06 Sep 2016 22:54:02 +0000
Message-ID: <18377.patch.170a1852fa87@nixpkgs.nixlore.dev>
In-Reply-To: <18377@nixpkgs.nixlore.dev>
References: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377/commits/170a1852fa87eed8eb796e0c038a8104b2c43ce3
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for the whole container should be longer than waiting for a
single service.

But now I just want to have a chance to see why the containers systemd
even thinks it should wait for dev-vda.device…
---
 nixos/modules/virtualisation/containers.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 413aa94339f1..c0d6a3ba6b4d 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -509,6 +509,8 @@ in
 
         Restart = "on-failure";
 
+        TimeoutStartSec = 360;
+
         # Hack: we don't want to kill systemd-nspawn, since we call
         # "machinectl poweroff" in preStop to shut down the
         # container cleanly. But systemd requires sending a signal
