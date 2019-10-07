From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/zfs: avoid script derivation for trim service
Date: Mon, 07 Oct 2019 09:47:27 +0000
Message-ID: <70601.patch.692656daf85d@nixpkgs.nixlore.dev>
In-Reply-To: <70601@nixpkgs.nixlore.dev>
References: <70601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70601/commits/692656daf85d17ceb8b9f0ad2a96aea208233857
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we only have a single pipe we can save the overhead of building a derivation
when creating the zfs trim service file when building the system.
---
 nixos/modules/tasks/filesystems/zfs.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 6cfa510a78a4..c8ba2cac0c10 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -558,9 +558,7 @@ in
         after = [ "zfs-import.target" ];
         path = [ packages.zfsUser ];
         startAt = cfgTrim.interval;
-        script = ''
-          zpool list -H -o name | xargs --no-run-if-empty -n1 zpool trim
-        '';
+        serviceConfig.ExecStart = "${pkgs.runtimeShell} -c 'zpool list -H -o name | xargs --no-run-if-empty -n1 zpool trim'";
       };
     })
   ];
