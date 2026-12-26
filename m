From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] nixos/pcscd: use /etc/reader.conf.d
Date: Sat, 26 Dec 2026 13:39:38 +0000
Message-ID: <607638.patch.7e36677204b7@nixpkgs.nixlore.dev>
In-Reply-To: <607638@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638/commits/7e36677204b77a5bb0d2fd2905ef476007e7a1a0
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226133938.yGi7LZO1IqmWobF48BDtz0_LDTp_ztd7ehspmuESaHY@z>

This has been the default for a while, if not explicitly specifying a
config file. Specifying a path to a single file, as we did so far is
only still allowed for backwards compat.

Move our config file to /etc/reader.d/nixos.conf.
This allows us to drop the explicit config arg. Also use long args for
the rest to more align with the upstream unit file.
---
 doc/release-notes/rl-2705.section.md      |  2 ++
 nixos/modules/services/hardware/pcscd.nix | 13 +++----------
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..a684f8d327f6 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -55,6 +55,8 @@
 
 - `mautrix-meta` has been updated, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
+- The `pcscd` NixOS module now writes its config to `/etc/reader.conf.d/nixos.conf`, to more align with the upstream paths.
+
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 5b977aa3250c..d01da13f4fd7 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -102,7 +102,7 @@ in
   };
 
   config = lib.mkIf config.services.pcscd.enable {
-    environment.etc."reader.conf".source = cfgFile;
+    environment.etc."reader.conf.d/nixos.conf".source = cfgFile;
 
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
@@ -126,17 +126,10 @@ in
         ) cfg.extendReaderNames;
       };
 
-      # If the cfgFile is empty and not specified (in which case the default
-      # /etc/reader.conf is assumed), pcscd will happily start going through the
-      # entire confdir (/etc in our case) looking for a config file and try to
-      # parse everything it finds. Doesn't take a lot of imagination to see how
-      # well that works. It really shouldn't do that to begin with, but to work
-      # around it, we force the path to the cfgFile.
-      #
-      # https://github.com/NixOS/nixpkgs/issues/121088
+      # Honor extraArgs
       serviceConfig.ExecStart = [
         ""
-        "${lib.getExe cfg.package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
+        "${lib.getExe cfg.package} --foreground --auto-exit ${lib.escapeShellArgs cfg.extraArgs}"
       ];
     };
 
