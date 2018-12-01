From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/boot: distribute systemd-time-wait-sync.service
Date: Sat, 01 Dec 2018 19:47:51 +0000
Message-ID: <51338.patch.d25378a83101@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338/commits/d25378a83101c6b70183ceba7bb29381ce463945
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:

    https://github.com/systemd/systemd/issues/5097
    https://github.com/systemd/systemd/pull/8494

The basic gist here is that by default, time-sync.target only is
activated upon the *start* of systemd-timesyncd.service, which may
restore a slightly wrong system clock that needs to be adjusted when
initial measurements complete.

The systemd-time-wait-sync service, instead, waits until the kernel
reports a remote synchronized system time and then releases and allows
time-sync.target to trigger. This means that services which require
synchronized clocks can reliably wait on time-sync.target to trigger
before proceeding (if the user is using systemd-timesyncd).

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/modules/system/boot/timesyncd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index 8282cdd6f3aa..e361ebb9ca7e 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -25,7 +25,7 @@ with lib;
 
   config = mkIf config.services.timesyncd.enable {
 
-    systemd.additionalUpstreamSystemUnits = [ "systemd-timesyncd.service" ];
+    systemd.additionalUpstreamSystemUnits = [ "systemd-timesyncd.service" "systemd-time-wait-sync.service" ];
 
     systemd.services.systemd-timesyncd = {
       wantedBy = [ "sysinit.target" ];
