From: "Casey Ransom" <casey.ransom@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Include ZFS commands in PATH for ZFS storagedriver
Date: Sun, 04 Oct 2015 06:03:56 +0000
Message-ID: <10223.patch.fee9e5bd5d2f@nixpkgs.nixlore.dev>
In-Reply-To: <10223@nixpkgs.nixlore.dev>
References: <10223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10223/commits/fee9e5bd5d2fbd435fca5da61be77ef6ef0c329b
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the ZFS storagedriver in docker, it shells out for the ZFS
commands. The path configuration for the systemd task does not include
ZFS, so if the driver is set to ZFS, add ZFS utilities to the PATH.

This will resolve https://github.com/NixOS/nixpkgs/issues/10127
---
 nixos/modules/virtualisation/docker.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 0115b972e80d..9de661ad8704 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -129,7 +129,8 @@ in
           LimitNPROC = 1048576;
         } // proxy_env;
 
-        path = [ pkgs.kmod ];
+        path = [ pkgs.kmod ] ++
+          (if cfg.storageDriver == "zfs" then [ pkgs.zfs ] else []) ;
         environment.MODULE_DIR = "/run/current-system/kernel-modules/lib/modules";
 
         postStart = cfg.postStart;
