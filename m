From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-enter: provide temporary users before the first boot
Date: Tue, 29 Dec 2026 11:40:57 +0000
Message-ID: <608893.patch.3130dd988485@nixpkgs.nixlore.dev>
In-Reply-To: <608893@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893/commits/3130dd9884857bd30cd5f5f67f65322063fa010c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systems using userborn or systemd-sysusers create their users on boot, so
setting passwords during the installation failed. Until then, bind-mount a
temporary passwd and group file in the chroot, with the users that have a
static UID and all normal users. Only the passwords are kept in the actual
installed system.

nixos-install no longer asks for a root password when /etc/shadow is a
symlink, because passwd would replace the symlink and lose the password.

Fixes #408507
---
 .../manual/configuration/user-mgmt.chapter.md |   8 +
 nixos/modules/config/users-groups.nix         |  34 +++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/installer.nix                     |  69 +++--
 nixos/tests/userborn-install.nix              | 250 ++++++++++++++++++
 pkgs/by-name/ni/nixos-enter/nixos-enter.8     |   7 +
 pkgs/by-name/ni/nixos-enter/nixos-enter.sh    |  40 +++
 pkgs/by-name/ni/nixos-install/nixos-install.8 |   4 +-
 .../by-name/ni/nixos-install/nixos-install.sh |   5 +-
 pkgs/by-name/us/userborn/package.nix          |   1 +
 10 files changed, 397 insertions(+), 22 deletions(-)
 create mode 100644 nixos/tests/userborn-install.nix

diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
index 613f4f7ca404..972df5916477 100644
--- a/nixos/doc/manual/configuration/user-mgmt.chapter.md
+++ b/nixos/doc/manual/configuration/user-mgmt.chapter.md
@@ -149,6 +149,14 @@ Userborn implements immutable users by re-mounting the password files
 read-only. This means that unlike when using the Perl script, trying to add a
 new user (e.g. via `useradd`) will fail right away.
 
+Userborn creates users and groups on boot, not during the installation. Before
+the first boot, `nixos-enter` provides temporary users and groups, so that you
+can set passwords with `passwd`. Only the passwords are kept. Adding users with
+`useradd` fails, and `chown` has no effect for normal users without a static
+{option}`users.users.<name>.uid`. If the password files are stored outside of
+`/etc`, `passwd` does not work either and you have to set the passwords in your
+configuration.
+
 ## Restrict usage time {#sec-restrict-usage-time}
 
 [Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/) is a screen time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself.
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c1eeb8c74c87..212a42585b57 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -659,6 +659,36 @@ let
     }
   );
 
+  usersAreCreatedOnBoot =
+    config.systemd.sysusers.enable
+    || (config.services.userborn.enable && !config.services.userborn.static);
+
+  # Used by nixos-enter before the first boot, when no users exist yet.
+  temporaryUsers =
+    let
+      # chown ignores this ID, so no files end up with a wrong owner.
+      unknownId = 4294967295;
+      idOrUnknown = id: toString (if id != null then id else unknownId);
+      users = lib.filter (u: u.enable && (u.uid != null || u.isNormalUser)) (lib.attrValues cfg.users);
+      groups = lib.filter (g: g.gid != null) (lib.attrValues cfg.groups);
+      passwdEntry =
+        u:
+        lib.concatStringsSep ":" [
+          u.name
+          "x"
+          (idOrUnknown u.uid)
+          (idOrUnknown (cfg.groups.${u.group}.gid or null))
+          u.description
+          u.home
+          (utils.toShellPath u.shell)
+        ];
+      groupEntry = g: "${g.name}:x:${toString g.gid}:${lib.concatStringsSep "," g.members}";
+    in
+    pkgs.linkFarm "temporary-users" {
+      passwd = pkgs.writeText "passwd" (lib.concatLines (map passwdEntry users));
+      group = pkgs.writeText "group" (lib.concatLines (map groupEntry groups));
+    };
+
   systemShells =
     let
       shells = mapAttrsToList (_: u: u.shell) cfg.users;
@@ -902,6 +932,10 @@ in
         else
           ""; # keep around for backwards compatibility
 
+      system.systemBuilderCommands = mkIf usersAreCreatedOnBoot ''
+        ln -s ${temporaryUsers} $out/temporary-users
+      '';
+
       systemd.services.linger-users = lib.mkIf cfg.manageLingering {
         wantedBy = [ "multi-user.target" ];
         after = [ "systemd-logind.service" ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..e18052299e54 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2005,6 +2005,7 @@ in
   userborn = runTest ./userborn.nix;
   userborn-immutable-etc = runTest ./userborn-immutable-etc.nix;
   userborn-immutable-users = runTest ./userborn-immutable-users.nix;
+  userborn-install = runTest ./userborn-install.nix;
   userborn-migration = runTest ./userborn-migration.nix;
   userborn-mutable-etc = runTest ./userborn-mutable-etc.nix;
   userborn-mutable-users = runTest ./userborn-mutable-users.nix;
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index bc3e30260894..f71b34f56c21 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -927,6 +927,27 @@ let
     grubUseEfi = true;
   };
 
+  simple-uefi-systemd-boot-config = {
+    createPartitions = ''
+      installer.succeed(
+          "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
+          + " mkpart ESP fat32 1M 170MiB"  # /boot
+          + " set 1 boot on"
+          + " mkpart primary linux-swap 170MiB 1024MiB"
+          + " mkpart primary ext4 1024MiB -1MiB",  # /
+          "udevadm settle",
+          "mkswap /dev/vda2 -L swap",
+          "swapon -L swap",
+          "mkfs.ext4 -L nixos /dev/vda3",
+          "mount -t ext4 LABEL=nixos /mnt",
+          "mkfs.vfat -n BOOT /dev/vda1",
+          "mkdir -p /mnt/boot",
+          "mount -t vfat LABEL=BOOT /mnt/boot",
+      )
+    '';
+    bootLoader = "systemd-boot";
+  };
+
   specialisation-test-extraconfig = {
     extraConfig = ''
       environment.systemPackages = [ pkgs.grub2 ];
@@ -1226,26 +1247,34 @@ in
   );
 
   # Simple GPT/UEFI configuration using systemd-boot with 3 partitions: ESP, swap & root filesystem
-  simpleUefiSystemdBoot = makeInstallerTest "simpleUefiSystemdBoot" {
-    createPartitions = ''
-      installer.succeed(
-          "flock /dev/vda parted --script /dev/vda -- mklabel gpt"
-          + " mkpart ESP fat32 1M 170MiB"  # /boot
-          + " set 1 boot on"
-          + " mkpart primary linux-swap 170MiB 1024MiB"
-          + " mkpart primary ext4 1024MiB -1MiB",  # /
-          "udevadm settle",
-          "mkswap /dev/vda2 -L swap",
-          "swapon -L swap",
-          "mkfs.ext4 -L nixos /dev/vda3",
-          "mount -t ext4 LABEL=nixos /mnt",
-          "mkfs.vfat -n BOOT /dev/vda1",
-          "mkdir -p /mnt/boot",
-          "mount -t vfat LABEL=BOOT /mnt/boot",
-      )
-    '';
-    bootLoader = "systemd-boot";
-  };
+  simpleUefiSystemdBoot = makeInstallerTest "simpleUefiSystemdBoot" simple-uefi-systemd-boot-config;
+
+  simpleUefiSystemdBootUserborn = makeInstallerTest "simpleUefiSystemdBootUserborn" (
+    simple-uefi-systemd-boot-config
+    // {
+      extraConfig = ''
+        services.userborn.enable = true;
+      '';
+      extraInstallerConfig = {
+        system.extraDependencies = [
+          pkgs.userborn
+          pkgs.userborn-import-legacy
+        ];
+      };
+      postInstallCommands = ''
+        with subtest("No users are created before the first boot"):
+            installer.fail("test -s /mnt/etc/passwd")
+
+        with subtest("Set the password of a normal user"):
+            installer.succeed("printf 'hunter2\\nhunter2\\n' | nixos-enter --root /mnt -c 'passwd alice'")
+      '';
+      postBootCommands = ''
+        target.wait_for_unit("userborn.service")
+        target.succeed("id alice")
+        target.succeed("grep '^alice:[$]y[$]' /etc/shadow")
+      '';
+    }
+  );
 
   simpleUefiGrub = makeInstallerTest "simpleUefiGrub" simple-uefi-grub-config;
 
diff --git a/nixos/tests/userborn-install.nix b/nixos/tests/userborn-install.nix
new file mode 100644
index 000000000000..263dd456440a
--- /dev/null
+++ b/nixos/tests/userborn-install.nix
@@ -0,0 +1,250 @@
+{ lib, pkgs, ... }:
+
+let
+  initialRootHashedPassword = "$y$j9T$6ueoTO5y7vvFsGvpQJEEa.$vubxgBiMnkTCtRtPD3hNiZHa7Nm1WsJeE9QomYqSRXB";
+
+  evalSystem =
+    module:
+    (import ../lib/eval-config.nix {
+      system = null;
+      modules = [
+        ../modules/profiles/minimal.nix
+        module
+        (
+          { config, ... }:
+          {
+            nixpkgs.pkgs = pkgs;
+            system.stateVersion = config.system.nixos.release;
+
+            services.userborn.enable = lib.mkDefault true;
+            users.users = {
+              root.initialHashedPassword = initialRootHashedPassword;
+              sysuser = {
+                isSystemUser = true;
+                group = "sysusers";
+              };
+            };
+            users.groups.sysusers = { };
+          }
+        )
+      ];
+    }).config.system.build.toplevel;
+
+  nspawnGuest = {
+    boot.isNspawnContainer = true;
+    boot.loader.initScript.enable = true;
+    networking.useHostResolvConf = false;
+  };
+
+  bootableDisk = {
+    boot.loader.grub.enable = false;
+    fileSystems."/" = {
+      device = "/dev/disk/by-label/nixos";
+      fsType = "ext4";
+    };
+  };
+
+  buildInChroot = pkgs.writeText "build-in-chroot.nix" ''
+    derivation {
+      name = "built-in-chroot";
+      builder = "/bin/sh";
+      args = [ "-c" "echo built > $out" ];
+      system = builtins.currentSystem;
+      preferLocalBuild = true;
+    }
+  '';
+
+  systems = {
+    default = evalSystem {
+      imports = [ nspawnGuest ];
+      users.users.alice.isNormalUser = true;
+    };
+    sysusers = evalSystem {
+      imports = [ nspawnGuest ];
+      services.userborn.enable = false;
+      systemd.sysusers.enable = true;
+    };
+    relocated = evalSystem {
+      imports = [ nspawnGuest ];
+      services.userborn.passwordFilesLocation = "/var/lib/nixos";
+    };
+    lix = evalSystem {
+      imports = [ nspawnGuest ];
+      nix.package = pkgs.lix;
+    };
+    mutable-overlay = evalSystem {
+      imports = [ bootableDisk ];
+      system.etc.overlay.enable = true;
+      users.users.alice.isNormalUser = true;
+    };
+    immutable-etc = evalSystem {
+      imports = [ bootableDisk ];
+      system.etc.overlay = {
+        enable = true;
+        mutable = false;
+      };
+    };
+  };
+in
+
+{
+  name = "userborn-install";
+
+  meta.maintainers = with lib.maintainers; [ nikstur ];
+
+  nodes.machine = {
+    nix.enable = true;
+    nix.settings.substituters = lib.mkForce [ ];
+    boot.kernelModules = [
+      "erofs"
+      "loop"
+      "overlay"
+    ];
+    virtualisation.additionalPaths = lib.attrValues systems;
+    virtualisation.diskSize = 12288;
+  };
+
+  testScript = ''
+    systems = {
+      ${lib.concatMapAttrsStringSep "\n  " (name: system: ''"${name}": "${system}",'') systems}
+    }
+
+    def root_of(name):
+      return f"/var/lib/machines/{name}"
+
+    def install(name):
+      root = root_of(name)
+      machine.succeed(f"mkdir --parents --mode=0755 {root}")
+      output = machine.succeed(
+        f"nixos-install --root {root} --system {systems[name]} --no-channel-copy --no-root-passwd 2>&1"
+      )
+      print(output)
+      return output
+
+    def enter(name, command):
+      return machine.succeed(f"nixos-enter --root {root_of(name)} --silent -c '{command}'")
+
+    def first_boot(name):
+      machine.succeed(f"systemd-run --unit={name} systemd-nspawn --machine={name} --directory={root_of(name)} /sbin/init")
+      machine.wait_until_succeeds(f"systemctl --machine={name} is-active multi-user.target")
+      machine.succeed(f"grep '^sysuser:' {root_of(name)}/etc/passwd")
+
+    def shutdown(name):
+      machine.succeed(f"machinectl stop {name}")
+      machine.wait_until_fails(f"machinectl status {name}")
+
+    def root_password(name):
+      return machine.succeed(f"grep '^root:' {root_of(name)}/etc/shadow").split(":")[1]
+
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("mkdir --parents /var/lib/machines && chmod 0755 /var/lib/machines")
+
+    for name in systems:
+      with subtest(f"{name}: root only exists inside nixos-enter"):
+        install(name)
+        t.assertEqual("root\n", enter(name, "whoami"))
+        machine.fail(f"nixos-enter --root {root_of(name)} -c false")
+        for location in ["etc", ".rw-etc/upper", "var/lib/nixos", "var/lib/nixos/etc"]:
+          for file in ["passwd", "group", "shadow"]:
+            machine.fail(f"test -s {root_of(name)}/{location}/{file}")
+        t.assertEqual("700", machine.succeed(f"stat --format=%a {root_of(name)}/root").strip())
+
+    for name in ["relocated", "immutable-etc"]:
+      with subtest(f"{name}: nixos-install does not ask for a root password that would be lost"):
+        output = machine.succeed(
+          f"timeout 60 script --quiet --return --command 'nixos-install --root {root_of(name)} --system {systems[name]} --no-channel-copy --no-bootloader' /dev/null < /dev/null 2>&1"
+        )
+        t.assertIn("not setting a root password", output)
+        t.assertNotIn("New password", output)
+
+    for name in ["default", "sysusers", "lix"]:
+      with subtest(f"{name}: sandboxed builds work before the first boot"):
+        root = root_of(name)
+        # The sandbox needs the root of the chroot to be a mount point.
+        machine.succeed(f"mount --bind {root} {root}")
+        machine.succeed(f"cp ${buildInChroot} {root}/build.nix")
+        enter(name, "nix-build --no-out-link --option substitute false /build.nix")
+        machine.succeed(f"umount {root}")
+
+    with subtest("Files are never given to a placeholder uid"):
+      root = root_of("default")
+      machine.succeed(f"touch {root}/owned")
+      enter("default", "chown alice:users /owned")
+      t.assertEqual("0:100", machine.succeed(f"stat --format=%u:%g {root}/owned").strip())
+      enter("default", "chown nixbld1 /owned")
+      t.assertEqual("30001", machine.succeed(f"stat --format=%u {root}/owned").strip())
+
+    with subtest("Concurrent sessions do not affect each other"):
+      machine.succeed(
+        f"systemd-run --unit=first-session --setenv=PATH=$PATH nixos-enter --root {root} -c 'touch /started; until test -e /continue; do sleep 0.1; done; whoami > /users; id --name --user alice >> /users; touch /finished'"
+      )
+      machine.wait_for_file(f"{root}/started")
+      t.assertEqual("root\n", enter("default", "whoami"))
+      machine.succeed(f"touch {root}/continue")
+      machine.wait_for_file(f"{root}/finished")
+      t.assertEqual("root\nalice\n", machine.succeed(f"cat {root}/users"))
+
+    with subtest("mutable-overlay: password of a normal user is kept"):
+      enter("mutable-overlay", "printf \"hunter2\\nhunter2\\n\" | passwd alice")
+      machine.succeed(f"grep '^alice:[$]y[$]' {root_of('mutable-overlay')}/.rw-etc/upper/shadow")
+
+    for name in ["default", "sysusers"]:
+      root = root_of(name)
+
+      with subtest(f"{name}: configured initial root password is applied on first boot"):
+        first_boot(name)
+        t.assertEqual("${initialRootHashedPassword}", root_password(name))
+        shutdown(name)
+
+      with subtest(f"{name}: entering a booted system does not touch its users"):
+        checksum = f"sha256sum {root}/etc/passwd {root}/etc/group {root}/etc/shadow"
+        before = machine.succeed(checksum)
+        enter(name, "id sysuser")
+        t.assertEqual(before, machine.succeed(checksum))
+
+      with subtest(f"{name}: root password set during the installation survives the first boot"):
+        machine.succeed(f"rm --force {root}/etc/passwd {root}/etc/group {root}/etc/shadow {root}/etc/gshadow {root}/etc/previous-userborn.json")
+        enter(name, "printf \"hunter2\\nhunter2\\n\" | passwd")
+        machine.fail(f"test -s {root}/etc/passwd")
+        t.assertEqual("0", machine.succeed(f"stat --format=%a {root}/etc/shadow").strip())
+        installed = root_password(name)
+        t.assertNotEqual("${initialRootHashedPassword}", installed)
+        enter(name, "whoami")
+        t.assertEqual(installed, root_password(name))
+        first_boot(name)
+        t.assertEqual(installed, root_password(name))
+        shutdown(name)
+
+    with subtest("Password of a normal user can be set before the first boot"):
+      root = root_of("default")
+      machine.succeed(f"rm --force {root}/etc/passwd {root}/etc/group {root}/etc/shadow {root}/etc/previous-userborn.json")
+      enter("default", "printf \"hunter2\\nhunter2\\n\" | passwd alice")
+      machine.fail(f"test -s {root}/etc/passwd")
+      installed = machine.succeed(f"grep '^alice:' {root}/etc/shadow").split(":")[1]
+      t.assertTrue(installed.startswith("$y$"))
+      first_boot("default")
+      t.assertEqual(installed, machine.succeed(f"grep '^alice:' {root}/etc/shadow").split(":")[1])
+      t.assertEqual("${initialRootHashedPassword}", root_password("default"))
+      t.assertIn("alice:x:1000:100:", machine.succeed(f"cat {root}/etc/passwd"))
+      shutdown("default")
+
+    with subtest("Calamares can set password hashes before the first boot"):
+      machine.succeed(f"rm --force {root}/etc/passwd {root}/etc/group {root}/etc/shadow {root}/etc/previous-userborn.json")
+      for entry in ["alice:${initialRootHashedPassword}", "root:!"]:
+        machine.succeed(f"echo '{entry}' | nixos-enter --root {root} --command 'chpasswd --encrypted'")
+      machine.fail(f"test -s {root}/etc/passwd")
+      first_boot("default")
+      shadow = machine.succeed(f"cat {root}/etc/shadow")
+      t.assertIn("alice:${initialRootHashedPassword}:", shadow)
+      t.assertIn("root:!:", shadow)
+      shutdown("default")
+
+    with subtest("Killing nixos-enter does not leave temporary users behind"):
+      machine.succeed(f"rm --force {root}/etc/passwd {root}/etc/group {root}/etc/shadow {root}/etc/previous-userborn.json")
+      machine.succeed(f"systemd-run --unit=killed-enter --setenv=PATH=$PATH nixos-enter --root {root} -c 'touch /entered; sleep infinity'")
+      machine.wait_for_file(f"{root}/entered")
+      machine.succeed("systemctl kill --signal=KILL killed-enter.service")
+      t.assertEqual("", machine.succeed(f"cat {root}/etc/passwd {root}/etc/group"))
+      t.assertEqual("root\n", enter("default", "whoami"))
+  '';
+}
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.8 b/pkgs/by-name/ni/nixos-enter/nixos-enter.8
index 646f92199d62..bcda90039ea0 100644
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.8
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.8
@@ -22,6 +22,13 @@
 This command runs a command in a NixOS chroot environment, that is, in a filesystem hierarchy previously prepared using
 .Xr nixos-install 8 .
 .
+.Pp
+Some systems only create their users on boot. Before the first boot of such a system,
+.Nm
+provides temporary users and groups, so that you can set passwords with
+.Xr passwd 1 .
+Only the passwords are kept. Adding users or groups fails, and changing the owner of a file to a normal user without a static UID has no effect.
+.
 .
 .
 .Sh OPTIONS
diff --git a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
index df9fc3681349..f4e71df31311 100755
--- a/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
+++ b/pkgs/by-name/ni/nixos-enter/nixos-enter.sh
@@ -93,6 +93,41 @@ chroot_add_resolv_conf() {
 
 chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf" >&2
 
+chroot_has_users() {
+    chroot "$mountPoint" "$system/sw/bin/bash" -c '[[ -s /etc/passwd ]]'
+}
+
+# The users are bind-mounted in our private mount namespace, so that only
+# passwords end up in the target system. The empty files that are used as mount
+# points stay behind, other sessions might have mounted over them as well.
+chroot_add_temporary_users() {
+    # shellcheck disable=SC2016
+    chroot "$mountPoint" "$system/sw/bin/bash" -c '
+        set -e
+        PATH=$1/sw/bin
+        umask 0022
+        install -m 0700 -d /root
+
+        passwordFiles=$(dirname "$(readlink -m /etc/passwd)")
+        mkdir -p "$passwordFiles"
+        cd "$passwordFiles"
+        touch passwd group
+        [[ -e shadow ]] || install -m 0000 /dev/null shadow
+
+        temporaryUsers=$(mktemp -d -p /run)
+        if [[ -e $1/temporary-users ]]; then
+            cp "$1/temporary-users/"{passwd,group} "$temporaryUsers"
+        else
+            echo "root:x:0:0:System administrator:/root:/run/current-system/sw/bin/bash" > "$temporaryUsers/passwd"
+            echo "root:x:0:" > "$temporaryUsers/group"
+        fi
+        chmod 0644 "$temporaryUsers/"{passwd,group}
+        mount --bind "$temporaryUsers/passwd" passwd
+        mount --bind "$temporaryUsers/group" group
+        rm -r "$temporaryUsers"
+    ' bash "$system"
+}
+
 (
     # If silent, write both stdout and stderr of activation script to /dev/null
     # otherwise, write both streams to stderr of this process
@@ -112,4 +147,9 @@ chroot_add_resolv_conf "$mountPoint" || echo "$0: failed to set up resolv.conf"
 # NIX_REMOTE is unset to not use the ISOs nix daemon by accident.
 unset HOSTNAME NIX_REMOTE TMPDIR
 
+# Systems that create their users on boot have none before the first boot.
+if ! chroot_has_users; then
+    chroot_add_temporary_users || echo "$0: failed to add temporary users" >&2
+fi
+
 exec chroot "$mountPoint" "${command[@]}"
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.8 b/pkgs/by-name/ni/nixos-install/nixos-install.8
index 8ae8099eea90..7eaaf7f31398 100644
--- a/pkgs/by-name/ni/nixos-install/nixos-install.8
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.8
@@ -77,7 +77,9 @@ configuration just installed.
 .It
 It prompts you for a password for the root account (unless
 .Fl -no-root-password
-is specified).
+is specified, or the password files are stored outside of
+.Pa /etc Ns
+).
 .El
 .
 .Pp
diff --git a/pkgs/by-name/ni/nixos-install/nixos-install.sh b/pkgs/by-name/ni/nixos-install/nixos-install.sh
index 43e4e747b216..e162f4f6f25d 100755
--- a/pkgs/by-name/ni/nixos-install/nixos-install.sh
+++ b/pkgs/by-name/ni/nixos-install/nixos-install.sh
@@ -332,7 +332,10 @@ fi
 # Ask the user to set a root password, but only if the passwd command
 # exists (i.e. when mutable user accounts are enabled).
 if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
-    if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
+    if nixos-enter --root "$mountPoint" -c 'test -L /etc/shadow'; then
+        # passwd replaces the symlink instead of writing to its target.
+        echo "not setting a root password because /etc/shadow is a symlink, set it in your NixOS configuration instead"
+    elif nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
         set +e
         nixos-enter --root "$mountPoint" -c 'echo "setting root password..." && /nix/var/nix/profiles/system/sw/bin/passwd'
         exit_code=$?
diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index 9784979c4a0f..b11837d53b79 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tests = {
       inherit (nixosTests)
         userborn
+        userborn-install
         userborn-migration
         userborn-mutable-users
         userborn-mutable-etc
