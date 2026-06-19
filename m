From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/etc-overlay: cover upperdir reconcile and fd-based mount
Date: Fri, 19 Jun 2026 16:22:31 +0000
Message-ID: <533343.patch.5d322ca30ac3@nixpkgs.nixlore.dev>
In-Reply-To: <533343@nixpkgs.nixlore.dev>
References: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343/commits/5d322ca30ac357a802707f7df984e44d4586f6e9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../activation/etc-overlay-immutable.nix      |  43 +++---
 .../tests/activation/etc-overlay-mutable.nix  | 139 ++++++++++++------
 2 files changed, 118 insertions(+), 64 deletions(-)

diff --git a/nixos/tests/activation/etc-overlay-immutable.nix b/nixos/tests/activation/etc-overlay-immutable.nix
index f9739d0ae537..07a4a9e9a71a 100644
--- a/nixos/tests/activation/etc-overlay-immutable.nix
+++ b/nixos/tests/activation/etc-overlay-immutable.nix
@@ -44,6 +44,11 @@
       users.mutableUsers = false;
       time.timeZone = "Utc";
 
+      # The default writable store (overlayfs) does not support file-backed
+      # erofs. nix.enable=false because nix-daemon-init chowns the 9p store.
+      virtualisation.writableStore = false;
+      nix.enable = false;
+
       # The standard resolvconf service tries to write to /etc and crashes,
       # which makes nixos-rebuild exit uncleanly when switching into the new generation
       services.resolved.enable = true;
@@ -61,17 +66,12 @@
       };
     };
 
-  testScript = # python
+  testScript =
+    { nodes, ... }:
+    # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
 
-      with subtest("/run/nixos-etc-metadata/ is mounted"):
-        print(machine.succeed("mountpoint /run/nixos-etc-metadata"))
-
-      with subtest("No temporary files leaked into stage 2"):
-        machine.succeed("[ ! -e /etc-metadata-image ]")
-        machine.succeed("[ ! -e /etc-basedir ]")
-
       with subtest("/etc is mounted as an overlay"):
         machine.succeed("findmnt --kernel --type overlay /etc")
 
@@ -88,26 +88,36 @@
             "systemctl show -P ConditionResult systemd-machine-id-commit.service"
         ).strip() == "no"
 
+      with subtest("file-backed erofs fast path was used"):
+        machine.fail("journalctl -b -o cat | grep -F 'falling back to a loop device'")
+        machine.fail("losetup --noheadings | grep etc-metadata")
+
       with subtest("modes work correctly"):
         machine.succeed("stat --format '%F' /etc/modetest | tee /dev/stderr | grep -q 'regular file'")
         machine.succeed("stat --format '%F' /etc/modetest2 | tee /dev/stderr | grep -q 'regular file'")
 
+      # The metadata layer is passed to overlayfs by fd, so it is not
+      # visible in the filesystem. Loop-mount the image to inspect it.
+      machine.succeed("mkdir -p /tmp/etc-metadata && mount -t erofs -o ro,loop ${nodes.machine.system.build.etcMetadataImage} /tmp/etc-metadata")
+
       with subtest("small regular files are inlined into the metadata image"):
         assert machine.succeed("cat /etc/inlinetest") == "inline-content\n"
         machine.succeed("stat --format '%a' /etc/inlinetest | tee /dev/stderr | grep -Eq '^640$'")
         # Inlined files are stored in the metadata erofs image, not redirected
         # to the basedir data layer, so they carry no overlay redirect xattr.
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/inlinetest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/inlinetest")
 
       with subtest("empty regular files are served from the metadata image"):
         assert machine.succeed("cat /etc/emptytest") == ""
         machine.succeed("stat --format '%F %s %a' /etc/emptytest | tee /dev/stderr | grep -Eq '^regular empty file 0 644$'")
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/emptytest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/emptytest")
 
       with subtest("large regular files are served from the basedir"):
         assert machine.succeed("wc -c < /etc/bigfile").strip() == "5000"
         assert machine.succeed("head -c 10 /etc/bigfile") == "aaaaaaaaaa"
-        machine.succeed("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/bigfile")
+        machine.succeed("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/bigfile")
+
+      machine.succeed("umount /tmp/etc-metadata")
 
       with subtest("direct symlinks point to the target without indirection"):
         assert machine.succeed("readlink -n /etc/localtime") == "/etc/zoneinfo/Utc"
@@ -151,14 +161,7 @@
 
         machine.succeed(f"{newergen} switch")
 
-        tmpMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc\\..*'").rstrip()
-        print(tmpMounts)
-        metaMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc-metadata.*'").rstrip()
-        print(metaMounts)
-
-        numOfTmpMounts = len(tmpMounts.splitlines())
-        numOfMetaMounts = len(metaMounts.splitlines())
-        assert numOfTmpMounts == 0, f"Found {numOfTmpMounts} remaining tmpmounts"
-        assert numOfMetaMounts == 1, f"Found {numOfMetaMounts} remaining metamounts"
+        leftovers = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc.*'").rstrip()
+        assert leftovers == "", f"Found leftover mounts under /run: {leftovers}"
     '';
 }
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index d2673bb6264d..d64a33d3e8df 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -12,6 +12,15 @@
       system.etc.overlay.mutable = true;
 
       environment.etc = {
+        # Submount targets that only exist in the lowerdir.
+        "dirmount/.keep".text = "";
+        lowerfilemount = {
+          text = "";
+          mode = "0644";
+        };
+        # https://github.com/NixOS/nixpkgs/pull/507963
+        "managed-subdir/managed-link".source = pkgs.emptyDirectory;
+        "managed-subdir/replaced-link".source = pkgs.emptyDirectory;
         modetest = {
           text = "foo";
           mode = "300";
@@ -39,13 +48,14 @@
         };
       };
 
+      # The default writable store (overlayfs) does not support file-backed
+      # erofs. nix.enable=false because nix-daemon-init chowns the 9p store.
+      virtualisation.writableStore = false;
+      nix.enable = false;
+
       specialisation.new-generation.configuration = {
         environment.etc."newgen".text = "newgen";
-        # Regression test for https://github.com/NixOS/nixpkgs/issues/505475:
-        # A symlink in a subdirectory that does not exist in the base generation's
-        # lowerdir. If something creates that subdirectory at runtime before
-        # switching (e.g. stage-2-init.sh creating /etc/nixos), overlayfs makes it
-        # opaque, hiding lowerdir content added by the new generation.
+        # https://github.com/NixOS/nixpkgs/issues/505475
         environment.etc."nixos/newlink".source = pkgs.emptyDirectory;
       };
       specialisation.newer-generation.configuration = {
@@ -53,20 +63,19 @@
       };
     };
 
-  testScript = # python
+  testScript =
+    { nodes, ... }:
+    # python
     ''
       newergen = machine.succeed("realpath /run/current-system/specialisation/newer-generation/bin/switch-to-configuration").rstrip()
 
-      with subtest("/run/nixos-etc-metadata/ is mounted"):
-        print(machine.succeed("mountpoint /run/nixos-etc-metadata"))
-
-      with subtest("No temporary files leaked into stage 2"):
-        machine.succeed("[ ! -e /etc-metadata-image ]")
-        machine.succeed("[ ! -e /etc-basedir ]")
-
       with subtest("/etc is mounted as an overlay"):
         machine.succeed("findmnt --kernel --type overlay /etc")
 
+      with subtest("file-backed erofs fast path was used in initrd"):
+        machine.fail("journalctl -b -o cat | grep -F 'falling back to a loop device'")
+        machine.fail("losetup --noheadings | grep etc-metadata")
+
       with subtest("modes work correctly"):
         machine.succeed("stat --format '%F' /etc/modetest | tee /dev/stderr | grep -Eq '^regular file$'")
         machine.succeed("stat --format '%a' /etc/modetest | tee /dev/stderr | grep -Eq '^300$'")
@@ -74,28 +83,33 @@
         machine.succeed("stat --format '%a' /etc/modetest2 | tee /dev/stderr | grep -Eq '^300$'")
 
       with subtest("/etc/nixos created by stage-2-init is opaque in upperdir"):
-        # stage-2-init.sh unconditionally runs `install -d /etc/nixos`. Since
-        # /nixos is not in the lowerdir, overlayfs creates it as an opaque dir
-        # in the upperdir. Verify this precondition for the regression test below.
+        # stage-2-init runs `install -d /etc/nixos`, which overlayfs makes
+        # opaque because nixos/ is not in the lowerdir.
         machine.succeed("test -d /.rw-etc/upper/nixos")
         print(machine.succeed("getfattr -h -d -m 'trusted.overlay' /.rw-etc/upper/nixos 2>&1 || true"))
 
+      # The metadata layer is passed to overlayfs by fd, so it is not
+      # visible in the filesystem. Loop-mount the image to inspect it.
+      machine.succeed("mkdir -p /tmp/etc-metadata && mount -t erofs -o ro,loop ${nodes.machine.system.build.etcMetadataImage} /tmp/etc-metadata")
+
       with subtest("small regular files are inlined into the metadata image"):
         assert machine.succeed("cat /etc/inlinetest") == "inline-content\n"
         machine.succeed("stat --format '%a' /etc/inlinetest | tee /dev/stderr | grep -Eq '^640$'")
         # Inlined files are stored in the metadata erofs image, not redirected
         # to the basedir data layer, so they carry no overlay redirect xattr.
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/inlinetest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/inlinetest")
 
       with subtest("empty regular files are served from the metadata image"):
         assert machine.succeed("cat /etc/emptytest") == ""
         machine.succeed("stat --format '%F %s %a' /etc/emptytest | tee /dev/stderr | grep -Eq '^regular empty file 0 644$'")
-        machine.fail("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/emptytest")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/emptytest")
 
       with subtest("large regular files are served from the basedir"):
         assert machine.succeed("wc -c < /etc/bigfile").strip() == "5000"
         assert machine.succeed("head -c 10 /etc/bigfile") == "aaaaaaaaaa"
-        machine.succeed("getfattr -h -n trusted.overlay.redirect /run/nixos-etc-metadata/bigfile")
+        machine.succeed("getfattr -h -n trusted.overlay.redirect /tmp/etc-metadata/bigfile")
+
+      machine.succeed("umount /tmp/etc-metadata")
 
       with subtest("switching to the same generation"):
         machine.succeed("/run/current-system/bin/switch-to-configuration test")
@@ -107,62 +121,99 @@
         machine.fail("stat /etc/newgen")
         machine.succeed("echo -n 'mutable' > /etc/mutable")
 
-        # Directory
+        # #507963: whiteout must be removed on switch.
+        machine.succeed("rm /etc/managed-subdir/managed-link")
+        machine.succeed("test -c /.rw-etc/upper/managed-subdir/managed-link")
+
+        # Directory submount, target only in upperdir.
         machine.succeed("mkdir /etc/mountpoint")
         machine.succeed("mount -t tmpfs tmpfs /etc/mountpoint")
         machine.succeed("touch /etc/mountpoint/extra-file")
 
-        # File
+        # Directory submount, target only in lowerdir.
+        machine.succeed("mount -t tmpfs tmpfs /etc/dirmount")
+        machine.succeed("touch /etc/dirmount/extra-file")
+
+        # File submount, target only in upperdir.
         machine.succeed("touch /etc/filemount")
         machine.succeed("mount --bind /dev/null /etc/filemount")
 
-        machine.succeed("/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch")
+        # File submount, target only in lowerdir.
+        machine.succeed("mount --bind /dev/null /etc/lowerfilemount")
+        machine.fail("test -e /.rw-etc/upper/lowerfilemount")
+
+        # RestrictSUIDSGID= makes openat2 fail with ENOSYS.
+        machine.succeed(
+            "systemd-run --wait --collect --pipe -p RestrictSUIDSGID=yes -- "
+            "/run/current-system/specialisation/new-generation/bin/switch-to-configuration switch"
+        )
 
         assert machine.succeed("cat /etc/newgen") == "newgen"
         assert machine.succeed("cat /etc/mutable") == "mutable"
+        machine.succeed("test -L /etc/managed-subdir/managed-link")
+        machine.fail("test -e /.rw-etc/upper/managed-subdir/managed-link")
 
-        # Regression test for https://github.com/NixOS/nixpkgs/issues/505475:
-        # The opaque /etc/nixos in the upperdir (created by stage-2-init.sh
-        # before /nixos existed in the lowerdir) must not hide lowerdir entries
-        # added by the new generation. The activation script must have cleared
-        # the stale opaque marker.
+        # #505475: opaque marker must be cleared on switch.
         print(machine.succeed("ls -la /etc/nixos/"))
         machine.succeed("test -L /etc/nixos/newlink")
         machine.fail("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/nixos")
 
         print(machine.succeed("findmnt /etc/mountpoint"))
         print(machine.succeed("stat /etc/mountpoint/extra-file"))
+        print(machine.succeed("findmnt /etc/dirmount"))
+        print(machine.succeed("stat /etc/dirmount/extra-file"))
+        machine.fail("test -e /.rw-etc/upper/dirmount")
         print(machine.succeed("findmnt /etc/filemount"))
+        print(machine.succeed("findmnt /etc/lowerfilemount"))
+        machine.fail("test -e /.rw-etc/upper/lowerfilemount")
 
         machine.succeed(f"{newergen} switch")
         assert machine.succeed("cat /etc/newergen") == "newergen"
 
-        tmpMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc\\..*'").rstrip()
-        print(tmpMounts)
-        metaMounts = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc-metadata.*'").rstrip()
-        print(metaMounts)
+        leftovers = machine.succeed("find /run -maxdepth 1 -type d -regex '/run/nixos-etc.*'").rstrip()
+        assert leftovers == "", f"Found leftover mounts under /run: {leftovers}"
+
+      with subtest("upperdir is reconciled against the metadata layer on boot (NixOS/nixpkgs#507963)"):
+        machine.succeed("test -L /etc/managed-subdir/managed-link")
+        machine.succeed("test -L /etc/managed-subdir/replaced-link")
+
+        machine.succeed("rm /etc/managed-subdir/managed-link")
+        machine.succeed("test -c /.rw-etc/upper/managed-subdir/managed-link")
+        machine.fail("test -e /etc/managed-subdir/managed-link")
+
+        machine.succeed("rm /etc/managed-subdir/replaced-link")
+        machine.succeed("echo -n mine > /etc/managed-subdir/replaced-link")
+        machine.succeed("test -f /.rw-etc/upper/managed-subdir/replaced-link")
+        assert machine.succeed("cat /etc/managed-subdir/replaced-link") == "mine"
 
-        numOfTmpMounts = len(tmpMounts.splitlines())
-        numOfMetaMounts = len(metaMounts.splitlines())
-        assert numOfTmpMounts == 0, f"Found {numOfTmpMounts} remaining tmpmounts"
-        assert numOfMetaMounts == 1, f"Found {numOfMetaMounts} remaining metamounts"
+        machine.succeed("echo -n keep > /etc/managed-subdir/user-file")
+        machine.succeed("echo -n keep > /etc/unmanaged-file")
 
-      with subtest("stale opaque markers are cleared by initrd on boot (NixOS/nixpkgs#505475)"):
-        # Simulate the bug precondition: an opaque /pam.d in the upperdir.
-        # /pam.d is guaranteed to exist as a directory in the metadata layer.
+        # redirect and origin are relative to the old lowerdir (#505475).
         machine.succeed("mkdir -p /.rw-etc/upper/pam.d")
         machine.succeed("setfattr -h -n trusted.overlay.opaque -v y /.rw-etc/upper/pam.d")
+        machine.succeed("setfattr -h -n trusted.overlay.redirect -v /elsewhere /.rw-etc/upper/pam.d")
         machine.succeed("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
-        # Also create a non-opaque upperdir directory that exists in the
-        # metadata layer, to ensure clear-etc-opaque tolerates the
-        # already-clear case.
-        machine.succeed("mkdir -p /.rw-etc/upper/systemd")
 
-        # Reboot and verify the initrd rw-etc service cleared the opaque marker.
-        machine.shutdown()
+        print(machine.succeed("ls -la /.rw-etc/upper/managed-subdir/"))
+
+        machine.succeed("sync")
+        machine.crash()
         machine.start()
         machine.wait_for_unit("multi-user.target")
+
+        print(machine.succeed("ls -la /etc/managed-subdir/ /.rw-etc/upper/managed-subdir/"))
+
+        machine.succeed("test -L /etc/managed-subdir/managed-link")
+        machine.fail("test -e /.rw-etc/upper/managed-subdir/managed-link")
+        machine.succeed("test -L /etc/managed-subdir/replaced-link")
+        machine.fail("test -e /.rw-etc/upper/managed-subdir/replaced-link")
+
         machine.fail("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
+        machine.fail("getfattr -h -n trusted.overlay.redirect /.rw-etc/upper/pam.d")
         machine.succeed("test -e /etc/pam.d/login")
+
+        assert machine.succeed("cat /etc/managed-subdir/user-file") == "keep"
+        assert machine.succeed("cat /etc/unmanaged-file") == "keep"
     '';
 }
