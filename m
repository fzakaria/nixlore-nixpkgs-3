From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: remove system.requiredKernelConfig
Date: Mon, 21 Dec 2026 00:40:02 +0000
Message-ID: <605280.patch.6710069c3ba0@nixpkgs.nixlore.dev>
In-Reply-To: <605280@nixpkgs.nixlore.dev>
References: <605280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605280/commits/6710069c3ba07ded22774a891845928bfb87c2f2
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 89b02241f4c5..f2d56a768dea 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -789,27 +789,6 @@ in
       PATH = lib.makeBinPath cfg.generatorPath;
     };
 
-    system.requiredKernelConfig = map config.lib.kernelConfig.isEnabled [
-      "DEVTMPFS"
-      "CGROUPS"
-      "INOTIFY_USER"
-      "SIGNALFD"
-      "TIMERFD"
-      "EPOLL"
-      "NET"
-      "SYSFS"
-      "PROC_FS"
-      "FHANDLE"
-      "CRYPTO_USER_API_HASH"
-      "CRYPTO_HMAC"
-      "CRYPTO_SHA256"
-      "DMIID"
-      "AUTOFS_FS"
-      "TMPFS_POSIX_ACL"
-      "TMPFS_XATTR"
-      "SECCOMP"
-    ];
-
     # Generate timer units for all services that have a ‘startAt’ value.
     systemd.timers = mapAttrs (name: service: {
       wantedBy = [ "timers.target" ];
