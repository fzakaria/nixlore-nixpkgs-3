From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] nixos/systemd: add systemd-validatefs@.service
Date: Thu, 24 Dec 2026 09:06:13 +0000
Message-ID: <606823.patch.c57047e5096f@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/c57047e5096f627a54f31f5a956b4b1cde947467
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090613.cCLB42PNLPT7-PX0mhEsmDNQgxahjg3QySqmScp-s-E@z>

systemd-gpt-auto-generator and systemd-fstab-generator use the
validatefs service template to validate that a filesystem is mounted in
the correct way, according to the filesystem's xattrs.
---
 nixos/modules/system/boot/systemd.nix        | 1 +
 nixos/modules/system/boot/systemd/initrd.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8aa463fd50d0..1423a3722a28 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -92,6 +92,7 @@ let
     "systemd-loop@.service"
     "systemd-remount-fs.service"
     "systemd-pstore.service"
+    "systemd-validatefs@.service"
     "local-fs.target"
     "local-fs-pre.target"
     "remote-fs.target"
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index a89f30e65500..5fd9a6378adb 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -109,6 +109,7 @@ let
     "systemd-poweroff.service"
     "systemd-reboot.service"
     "systemd-sysctl.service"
+    "systemd-validatefs@.service"
     "timers.target"
     "umount.target"
     "systemd-bsod.service"
@@ -618,6 +619,7 @@ in
         "${cfg.package}/lib/systemd/systemd-shutdown"
         "${cfg.package}/lib/systemd/systemd-sulogin-shell"
         "${cfg.package}/lib/systemd/systemd-sysctl"
+        "${cfg.package}/lib/systemd/systemd-validatefs"
         "${cfg.package}/lib/systemd/systemd-bsod"
         "${cfg.package}/lib/systemd/systemd-sysroot-fstab-check"
         "${cfg.package}/lib/systemd/systemd-factory-reset"
