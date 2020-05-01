From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_Revert_"Revert_"nixos/systemd.nix:_don=E2=80=99t_re?= =?utf-8?q?quire_online_for_multi-user.target""?=
Date: Fri, 01 May 2020 15:28:04 +0000
Message-ID: <86484.patch.0682131f1467@nixpkgs.nixlore.dev>
In-Reply-To: <86484@nixpkgs.nixlore.dev>
References: <86484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86484/commits/0682131f1467b32c6deb66f85762ba4a5ab130bf
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 15d761a525a025de0680b62e8ab79a9d183f313d.
This undoes the revert of 764c8203b833176d546395a5c1adf193a9ca73f8,
fixing the VM tests afterwards.
---
 nixos/modules/system/boot/systemd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 2167df60bc9a..58e2f9d3bfce 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1033,7 +1033,6 @@ in
     systemd.services.systemd-journald.stopIfChanged = false;
     systemd.targets.local-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
-    systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
     systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.mount" ];
 
     # Don't bother with certain units in containers.
