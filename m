From: "Raul E Rangel" <raul@bestmail.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/zfs: support importing non-root pools in initrd
Date: Tue, 22 Dec 2026 23:34:46 +0000
Message-ID: <606205.patch.e47f040d50a2@nixpkgs.nixlore.dev>
In-Reply-To: <606205@nixpkgs.nixlore.dev>
References: <606205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606205/commits/e47f040d50a2219f5f3aedd7fd86d0ecdc4229c6
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, during stage 1 NixOS only imported pools that backed filesystems
needed for boot (such as / or entries with neededForBoot = true). Non-root
pools were not imported until stage 2, after initrd SSH had stopped (and,
for pools mounted through fileSystems, before stage-2 sshd could start).
This included pools in boot.zfs.extraPools and pools mounted only in
stage 2. As a result, unlocking an encrypted non-root pool over SSH
required adding a dummy mountpoint with neededForBoot = true.

Add boot.zfs.pools.<name>.importInInitrd so that any pool can be imported
and unlocked during stage 1 alongside the root pool. Setting this option:

- adds the pool to initrdPools and allPools,
- enables ZFS support in both initrd and stage 2 when at least one pool
  sets it, so that systems with a non-ZFS root filesystem work too,
- adds a top-level assertion that boot.initrd.enable and initrd ZFS
  support are enabled, so that a pool is never dropped from both stage 1
  and stage 2 (even if ZFS is forced off in both stages),
- leaves mounts that are only needed in stage 2 out of the dependencies
  of stage-1 units,
- keeps the pool attached to zfs-import.target even when all of its
  fileSystems entries set noauto, and
- uses boot.zfs.forceImportAll instead of boot.zfs.forceImportRoot for
  non-root import units in stage 1, matching stage-2 behavior.

Move zfs-import.target from requiredBy to wantedBy on zfs-import-<pool>
units, while keeping filesystem mount units in requiredBy. That way, a
failed root pool still triggers emergency mode through its mount unit,
while a failed non-root pool no longer aborts zfs-import.target before
sibling pools finish unlocking. Document in importInInitrd that a failed
stage-1 import does not retry in stage 2 and that stage-2 fileSystems
entries on the pool should set nofail.

Also explicitly order zfs-import.target before zfs.target and zfs.target
before initrd.target in stage 1, rather than relying on target default
dependencies. Both targets remain wired with wantedBy so that a missing or
failed non-root pool does not cause stage 1 to enter emergency mode.

Add the VM test nixosTests.zfs.initrd-extra-pool, which unlocks an
encrypted non-root pool over initrd SSH using command="systemctl default"
alongside a failing sibling pool (broken) whose key file is missing. It
verifies that stage 2 mounts both a native dataset and a legacy dataset
declared in fileSystems, that broken remains ununlocked with no stage-2
import unit, and that the journal contains no systemd ordering cycles.

Fixes #291223

Assisted-by: Antigravity (Neon)
---
 nixos/modules/tasks/filesystems/zfs.nix |  75 +++++++++--
 nixos/tests/zfs.nix                     | 170 ++++++++++++++++++++++++
 2 files changed, 235 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f2ecde738499..f8c67d7026fe 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -44,11 +44,15 @@ let
 
   zfsFilesystems = lib.filter (x: x.fsType == "zfs") config.system.build.fileSystems;
 
-  allPools = lib.unique ((map fsToPool zfsFilesystems) ++ cfgZfs.extraPools);
+  initrdExtraPools = lib.attrNames (lib.filterAttrs (_: p: p.importInInitrd) cfgZfs.pools);
+
+  allPools = lib.unique ((map fsToPool zfsFilesystems) ++ cfgZfs.extraPools ++ initrdExtraPools);
 
   rootPools = lib.unique (map fsToPool (lib.filter utils.fsNeededForBoot zfsFilesystems));
 
-  dataPools = lib.unique (lib.filter (pool: !(lib.elem pool rootPools)) allPools);
+  initrdPools = lib.unique (rootPools ++ initrdExtraPools);
+
+  dataPools = lib.unique (lib.filter (pool: !(lib.elem pool initrdPools)) allPools);
 
   snapshotNames = [
     "frequent"
@@ -122,7 +126,7 @@ let
   getPoolMounts =
     prefix: pool:
     let
-      poolFSes = getPoolFilesystems pool;
+      poolFSes = lib.filter (fs: prefix == "" || utils.fsNeededForBoot fs) (getPoolFilesystems pool);
 
       # Remove the "/" suffix because even though most mountpoints
       # won't have it, the "/" mountpoint will, and we can't have the
@@ -164,12 +168,16 @@ let
         "systemd-ask-password-console.service"
       ]
       ++ lib.optional (config.boot.initrd.clevis.useTang) "network-online.target";
-      requiredBy =
+      requiredBy = getPoolMounts prefix pool;
+      wantedBy =
         let
           poolFilesystems = getPoolFilesystems pool;
-          noauto = poolFilesystems != [ ] && lib.all (fs: lib.elem "noauto" fs.options) poolFilesystems;
+          noauto =
+            !(lib.elem pool initrdExtraPools)
+            && poolFilesystems != [ ]
+            && lib.all (fs: lib.elem "noauto" fs.options) poolFilesystems;
         in
-        getPoolMounts prefix pool ++ lib.optional (!noauto) "zfs-import.target";
+        lib.optional (!noauto) "zfs-import.target";
       before = getPoolMounts prefix pool ++ [
         "shutdown.target"
         "zfs-import.target"
@@ -430,6 +438,33 @@ in
                 defaultText = "config.boot.zfs.devNodes";
                 description = options.boot.zfs.devNodes.description;
               };
+
+              importInInitrd = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                example = true;
+                description = ''
+                  Whether to import this pool during stage 1 (initrd) instead of stage 2.
+
+                  Enable this for encrypted non-root pools so that you can unlock them over
+                  initrd SSH alongside the root pool, before stage 2 starts. This applies,
+                  for example, to pools in {option}`boot.zfs.extraPools` or pools mounted
+                  through {option}`fileSystems` without `neededForBoot = true`.
+
+                  Setting this option imports the pool in stage 1 without listing it in
+                  {option}`boot.zfs.extraPools`, even when all of its {option}`fileSystems`
+                  entries have the `noauto` option. Pools that back filesystems needed for
+                  boot are already imported in stage 1 regardless of this setting. Datasets
+                  with `keylocation=file://` must have their key files available inside the
+                  initrd (for example, through {option}`boot.initrd.secrets`).
+
+                  If importing or unlocking a non-root pool fails in stage 1 (for example,
+                  after wrong passphrases, a timeout, or a missing disk), boot continues
+                  into stage 2 without a stage-2 `zfs-import-<pool>` unit to retry. Add
+                  `nofail` to any stage-2 {option}`fileSystems` entries on that pool if you
+                  do not want a failed stage-1 import to drop stage 2 into emergency mode.
+                '';
+              };
             };
           }
         );
@@ -675,6 +710,20 @@ in
   ###### implementation
 
   config = lib.mkMerge [
+    (lib.mkIf (initrdExtraPools != [ ]) {
+      boot.supportedFilesystems.zfs = true;
+      boot.initrd.supportedFilesystems.zfs = true;
+    })
+
+    {
+      assertions = [
+        {
+          assertion = initrdExtraPools != [ ] -> config.boot.initrd.enable && inInitrd;
+          message = "boot.zfs.pools.<name>.importInInitrd requires an initrd with ZFS support enabled.";
+        }
+      ];
+    }
+
     (lib.mkIf cfgZfs.enabled {
       assertions = [
         {
@@ -744,13 +793,19 @@ in
               lib.nameValuePair "zfs-import-${pool}" (createImportService {
                 inherit pool;
                 systemd = config.boot.initrd.systemd.package;
-                force = cfgZfs.forceImportRoot;
+                force = if lib.elem pool rootPools then cfgZfs.forceImportRoot else cfgZfs.forceImportAll;
                 prefix = "/sysroot";
               })
-            ) rootPools
+            ) initrdPools
           );
-          targets.zfs-import.wantedBy = [ "zfs.target" ];
-          targets.zfs.wantedBy = [ "initrd.target" ];
+          targets.zfs-import = {
+            wantedBy = [ "zfs.target" ];
+            before = [ "zfs.target" ];
+          };
+          targets.zfs = {
+            wantedBy = [ "initrd.target" ];
+            before = [ "initrd.target" ];
+          };
           extraBin = {
             zpool = "${cfgZfs.package}/sbin/zpool";
             zfs = "${cfgZfs.package}/sbin/zfs";
diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 9b4f4b8cbdc6..6b9e325b3639 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -335,4 +335,174 @@ in
       )
     '';
   };
+
+  initrd-extra-pool = runTest {
+    name = "zfs-initrd-extra-pool";
+
+    nodes = {
+      server =
+        { config, pkgs, ... }:
+        let
+          eth1Addrs = config.networking.interfaces.eth1.ipv4.addresses;
+        in
+        {
+          virtualisation = {
+            emptyDiskImages = [ 4096 ];
+            useBootLoader = true;
+            useEFIBoot = true;
+          };
+          boot.loader.systemd-boot.enable = true;
+          boot.loader.timeout = 0;
+          boot.loader.efi.canTouchEfiVariables = true;
+          networking.hostId = "deadbeef";
+          boot.supportedFilesystems = [ "zfs" ];
+          boot.zfs.devNodes = "/dev/disk/by-uuid";
+          boot.zfs.forceImportRoot = false;
+          environment.systemPackages = [ pkgs.parted ];
+          environment.etc."initrd_ssh_host_ed25519_key" = {
+            source = ./initrd-network-ssh/ssh_host_ed25519_key;
+            mode = "0600";
+          };
+
+          specialisation.initrdExtraPool.configuration = {
+            boot.zfs.pools.extra.importInInitrd = true;
+            boot.zfs.pools.broken.importInInitrd = true;
+            virtualisation.fileSystems."/mnt/extra-legacy" = {
+              device = "extra/legacy";
+              fsType = "zfs";
+            };
+            boot.initrd.network = {
+              enable = true;
+              flushBeforeStage2 = true;
+              ssh = {
+                enable = true;
+                port = 22;
+                authorizedKeys = [
+                  ''command="systemctl default" ${lib.readFile ./initrd-network-ssh/id_ed25519.pub}''
+                ];
+                hostKeys = [ "/etc/initrd_ssh_host_ed25519_key" ];
+              };
+            };
+            boot.initrd.systemd.network.networks."10-test-eth1" = {
+              matchConfig.Name = "eth1";
+              address = map (a: "${a.address}/${toString a.prefixLength}") eth1Addrs;
+            };
+          };
+        };
+
+      client =
+        { nodes, ... }:
+        {
+          environment.etc = {
+            knownHosts.text = "server,${nodes.server.networking.primaryIPAddress} ${lib.readFile ./initrd-network-ssh/ssh_host_ed25519_key.pub}";
+            sshKey = {
+              source = ./initrd-network-ssh/id_ed25519;
+              mode = "0600";
+            };
+          };
+        };
+    };
+
+    testScript =
+      { nodes, ... }:
+      let
+        initrdExtraPool = nodes.server.specialisation.initrdExtraPool.configuration.system.build.toplevel;
+        unlockScript = pkgs.writeText "unlock-initrd-ssh.py" ''
+          import os, pty, select, subprocess, time
+
+          master, slave = pty.openpty()
+          p = subprocess.Popen(
+              [
+                  "ssh",
+                  "-tt",
+                  "-i", "/etc/sshKey",
+                  "-o", "UserKnownHostsFile=/etc/knownHosts",
+                  "root@server",
+              ],
+              stdin=slave,
+              stdout=slave,
+              stderr=slave,
+              close_fds=True,
+          )
+          os.close(slave)
+          buf = b""
+          sent = False
+          deadline = time.time() + 300
+          while time.time() < deadline:
+              r, _, _ = select.select([master], [], [], 0.5)
+              if r:
+                  try:
+                      chunk = os.read(master, 4096)
+                  except OSError:
+                      break
+                  if not chunk:
+                      break
+                  buf += chunk
+                  if not sent and b"Enter key for extra:" in buf:
+                      os.write(master, b"extrapass\n")
+                      sent = True
+                      deadline = min(deadline, time.time() + 10)
+              elif p.poll() is not None:
+                  break
+          if p.poll() is None:
+              p.terminate()
+              try:
+                  p.wait(timeout=5)
+              except subprocess.TimeoutExpired:
+                  p.kill()
+                  p.wait()
+          os.close(master)
+          assert sent, f"never saw prompt: {buf!r}"
+        '';
+      in
+      # python
+      ''
+        client.start()
+        server.start()
+        server.wait_for_unit("multi-user.target")
+        client.wait_for_unit("network.target")
+
+        server.succeed(
+            "parted --script /dev/vdb mklabel msdos",
+            "parted --script /dev/vdb -- mkpart primary 1024M 2048M",
+            "parted --script /dev/vdb -- mkpart primary 2048M -1s",
+            "echo extrapass | zpool create -O encryption=aes-256-gcm -O keyformat=passphrase extra /dev/vdb1",
+            "echo ok > /extra/hello",
+            "zfs create -o mountpoint=legacy extra/legacy",
+            "mkdir -p /mnt/extra-legacy",
+            "mount -t zfs extra/legacy /mnt/extra-legacy",
+            "echo legacy > /mnt/extra-legacy/hello",
+            "umount /mnt/extra-legacy",
+            "echo brokenpass > /tmp/broken.key",
+            "zpool create -O mountpoint=none -O encryption=aes-256-gcm -O keyformat=passphrase -O keylocation=file:///tmp/broken.key broken /dev/vdb2",
+            "rm /tmp/broken.key",
+            "${initrdExtraPool}/bin/switch-to-configuration boot",
+            "sync",
+            "zpool export extra",
+            "zpool export broken",
+        )
+
+        server.crash()
+        server.start()
+
+        # Confirm the failing sibling pool finishes failing before unlocking extra,
+        # proving wantedBy = [ "zfs-import.target" ] keeps stage-1 unlock alive.
+        server.wait_for_console_text('Failed to start Import ZFS pool "broken"')
+        client.wait_for_open_port(22, "server")
+
+        # Unlock the non-root pool over initrd SSH via command="systemctl default".
+        client.succeed("${pkgs.python3}/bin/python3 ${unlockScript}")
+
+        server.wait_for_unit("multi-user.target")
+        server.succeed(
+            "zfs get -Ho value keystatus extra | grep -Fx available",
+            "zfs get -Ho value keystatus broken | grep -Fx unavailable",
+            "grep -Fx ok /extra/hello",
+            "grep -Fx legacy /mnt/extra-legacy/hello",
+        )
+        server.fail("systemctl cat zfs-import-extra.service")
+        server.fail("systemctl cat zfs-import-broken.service")
+        server.fail("journalctl -b | grep -i 'ordering cycle'")
+      '';
+  };
 }
