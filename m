From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/95] nixos/libvirt: Remove non-functional service libvirt-guests
Date: Tue, 28 Jun 2016 05:57:34 +0000
Message-ID: <16567.patch.b958fc93db57@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567/commits/b958fc93db573df00b61e8056fd64a83de7b0860
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't have a start script, so it hasn't worked at all in
a long time.
---
 nixos/modules/virtualisation/libvirtd.nix | 28 -----------------------
 1 file changed, 28 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 67fbb8263b05..98828c280bf9 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -162,34 +162,6 @@ in
           '';
       };
 
-    systemd.services."libvirt-guests" = {
-      description = "Libvirt Virtual Machines";
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "libvirtd.service" ];
-      after = [ "libvirtd.service" ];
-
-      restartIfChanged = false;
-
-      path = with pkgs; [ gettext libvirt gawk ];
-
-      preStart = ''
-        mkdir -p /var/lock/subsys -m 755
-        ${pkgs.libvirt}/etc/rc.d/init.d/libvirt-guests start || true
-      '';
-
-      postStop = ''
-        export PATH=${pkgs.gettext}/bin:$PATH
-        export ON_SHUTDOWN=${cfg.onShutdown}
-        ${pkgs.libvirt}/etc/rc.d/init.d/libvirt-guests stop
-      '';
-
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-      };
-    };
-
     users.extraGroups.libvirtd.gid = config.ids.gids.libvirtd;
 
   };
