From: "Marwan Aljubeh" <marwan.aljubeh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix kbfs to not assume fuse is installed
Date: Fri, 22 Nov 2019 19:34:26 +0000
Message-ID: <73930.patch.e5ff89395b9a@nixpkgs.nixlore.dev>
In-Reply-To: <73930@nixpkgs.nixlore.dev>
References: <73930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73930/commits/e5ff89395b9ab25f2d76477d22fca0c099f1d361
X-GitHub-Login: maljub01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/kbfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index 263b70d04a56..b6c8f8650275 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -52,7 +52,7 @@ in {
       serviceConfig = {
         ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${cfg.mountPoint}";
         ExecStart = "${pkgs.kbfs}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
-        ExecStopPost = "/run/wrappers/bin/fusermount -u ${cfg.mountPoint}";
+        ExecStopPost = "${pkgs.fuse}/bin/fusermount -u ${cfg.mountPoint}";
         Restart = "on-failure";
         PrivateTmp = true;
       };
