From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixos/zrepl: don't require local-fs.target
Date: Sat, 21 Nov 2026 12:32:27 +0000
Message-ID: <591265.patch.f295aadae944@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f295aadae944f5a9095a8079614343438c6ba7b9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is redundant and stops/starts the service needlessly on switch.

local-fs.target is stopped and started on every switch, which causes
zrepl to be stopped too, even when its configuration has not changed.
This interrupts any replication in progress.

zrepl.service has default dependencies, so it already already depends on
sysinit.target, which itself wants local-fs.target. So we have the
desired ordering already.
---
 nixos/modules/services/backup/zrepl.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/backup/zrepl.nix b/nixos/modules/services/backup/zrepl.nix
index 4e8df0ace9fb..ce5c9b746cb2 100644
--- a/nixos/modules/services/backup/zrepl.nix
+++ b/nixos/modules/services/backup/zrepl.nix
@@ -46,7 +46,6 @@ in
     # Note that pkgs.zrepl copies and adapts the upstream systemd unit, and
     # the fields defined here only override certain fields from that unit.
     systemd.services.zrepl = {
-      requires = [ "local-fs.target" ];
       wantedBy = [ "zfs.target" ];
       after = [ "zfs.target" ];
 
