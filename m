From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zpool-trim.service: Enable choosing pools
Date: Wed, 13 Nov 2019 03:11:15 +0000
Message-ID: <73322.patch.385a4a0e8a6f@nixpkgs.nixlore.dev>
In-Reply-To: <73322@nixpkgs.nixlore.dev>
References: <73322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73322/commits/385a4a0e8a6fb52c9b612e70ddf567ce091cce2b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index fe11917c609c..4032f8618e8b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -286,6 +286,16 @@ in
           <manvolnum>7</manvolnum></citerefentry>.
         '';
       };
+
+      pools = mkOption {
+        default = [];
+        type = types.listOf types.str;
+        example = [ "tank" ];
+        description = ''
+          List of ZFS pools to periodically trim. If empty, all pools
+          will be trimmed.
+        '';
+      };
     };
 
     services.zfs.autoScrub = {
@@ -557,7 +567,16 @@ in
         after = [ "zfs-import.target" ];
         path = [ packages.zfsUser ];
         startAt = cfgTrim.interval;
-        serviceConfig.ExecStart = "${pkgs.runtimeShell} -c 'zpool list -H -o name | xargs --no-run-if-empty -n1 zpool trim'";
+        script = let
+          pools = if cfgTrim.pools != [] then
+            concatMapStringsSep " " escapeShellArg cfgTrim.pools
+          else
+            "$(zpool list -H -o name)";
+        in ''
+          for pool in ${pools}; do
+            zpool trim "$pool"
+          done
+        '';
       };
     })
   ];
