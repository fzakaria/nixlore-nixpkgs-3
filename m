From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd: register package in services.dbus.packages
Date: Sun, 27 Dec 2026 14:58:37 +0000
Message-ID: <608084.patch.46dece5dd03a@nixpkgs.nixlore.dev>
In-Reply-To: <608084@nixpkgs.nixlore.dev>
References: <608084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608084/commits/46dece5dd03ae11ded8a1f93d34a9012f9e7efd7
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd ships dbus policies and services in share/dbus-1, currently
found only via system.path. Register it explicitly so dbus still loads
them when system.path is excluded.

Assisted-by: Antigravity 1.5.29 (Gemini Neon)
---
 nixos/modules/system/boot/systemd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 621f1377f7af..664f0b81084b 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -707,7 +707,10 @@ in
         "sysctl.d/50-default.conf".source = "${cfg.package}/example/sysctl.d/50-default.conf";
       };
 
-    services.dbus.enable = true;
+    services.dbus = {
+      enable = true;
+      packages = [ cfg.package ];
+    };
 
     users.users.systemd-network = {
       uid = config.ids.uids.systemd-network;
