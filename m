From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dhcpcd: clear exit code of exitHook
Date: Fri, 14 Apr 2017 21:14:46 +0000
Message-ID: <24909.patch.7a9bbcab1277@nixpkgs.nixlore.dev>
In-Reply-To: <24909@nixpkgs.nixlore.dev>
References: <24909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24909/commits/7a9bbcab127750fa06b514dc263d329a0d4a49e3
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index 7eeceb7407c6..feea25bc293e 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -73,6 +73,9 @@ let
           # applies to openntpd.
           ${config.systemd.package}/bin/systemctl try-restart ntpd.service
           ${config.systemd.package}/bin/systemctl try-restart openntpd.service
+
+          # exit code of last command is propagated, so we have to clear it
+          true
       fi
 
       ${cfg.runHook}
