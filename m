From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] zfs.nix
Date: Thu, 04 Jul 2019 15:54:13 +0000
Message-ID: <64306.patch.64d159217ba1@nixpkgs.nixlore.dev>
In-Reply-To: <64306@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306/commits/64d159217ba1f47852c2e74a2877c5486243c164
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index bef6251fd733..8ab9d76d2562 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -863,23 +863,6 @@ in
         };
       };
     })
-    
-    (mkIf enableZED {
-      systemd.services.zfs-zed = {
-        description = "ZFS Event Daemon (zed)";
-        documentation = [ "man:zed(8)" ];
-        wantedBy = [ "zfs.target" ];
-        aliases = [ "zed.service" ];
-        restartIfChanged = true;
-        restartTriggers = [ "on-abort" ];
-        serviceConfig = {
-          Type = "oneshot";
-        };
-        script = ''
-          ${packages.zfsUser}/sbin/zed -F
-        '';
-      };
-    })
-    
+
   ];
 }
