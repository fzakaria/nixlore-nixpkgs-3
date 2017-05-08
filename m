From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] kbfs service: Remove explicit 'RestartSec' property from kbfs user service
Date: Mon, 08 May 2017 08:01:24 +0000
Message-ID: <25610.patch.5e6a4d45f500@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610/commits/5e6a4d45f5007ce9a14e373af995267ce06a56cd
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/kbfs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index 91b2979dbe8c..f776db3a8de6 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -69,7 +69,6 @@ in {
       postStop = "fusermount -u ${cfg.mountPoint}";
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
-        RestartSec = 3;
         Restart = "on-failure";
       };
     };
