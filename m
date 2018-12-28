From: "John Axel Eriksson" <john@insane.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: add systemd suspend-then-hibernate target + service
Date: Fri, 28 Dec 2018 22:38:56 +0000
Message-ID: <53025.patch.d377087892ef@nixpkgs.nixlore.dev>
In-Reply-To: <53025@nixpkgs.nixlore.dev>
References: <53025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53025/commits/d377087892ef714aa1667f6564e243676954827f
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The target and service are both needed for systemctl
suspend-then-hibernate to actually work.
---
 nixos/modules/system/boot/systemd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index d1029bb57982..91fc24bd0cb4 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -108,11 +108,13 @@ let
       # Hibernate / suspend.
       "hibernate.target"
       "suspend.target"
+      "suspend-then-hibernate.target"
       "sleep.target"
       "hybrid-sleep.target"
       "systemd-hibernate.service"
       "systemd-hybrid-sleep.service"
       "systemd-suspend.service"
+      "systemd-suspend-then-hibernate.service"
 
       # Reboot stuff.
       "reboot.target"
