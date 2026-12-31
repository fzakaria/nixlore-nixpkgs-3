From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libguestfs-appliance-nix: init
Date: Thu, 31 Dec 2026 16:29:23 +0000
Message-ID: <607728.c8259613507@nixpkgs.nixlore.dev>
In-Reply-To: <607728@nixpkgs.nixlore.dev>
References: <607728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607728#issuecomment-8259613507
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on x86_64-linux with KVM. The version bumps and the rename look good, but the Nix appliance doesn't boot there. Blockers:

`guestfsd: open: /dev/virtio-ports/org.libguestfs.channel.0: No such file or directory`. `CONFIG_VIRTIO_CONSOLE` is `y` on aarch64 but `m` on x86_64, and it isn't in `requiredModules`. udev doesn't load it either: `udevadm trigger` defaults to `action=change`, while eudev's `80-drivers.rules` only handles `add`. `virtio_net` has the same problem, so networking is broken too. Supermin avoids this by putting `virtio*.ko` in its initrd.

With the modules above added, 16 of 20 attempts failed with `wrong fs type` (Fedora appliance: 0 of 20). libmount built with udev support reads the filesystem type from the udev database, which is still stale right after `mkfs`, and then only tries what is in `/proc/filesystems` (just `ext2` on x86_64). With `util-linuxMinimal` it was 0 of 20. I'd expect this on aarch64 as well for filesystems built as modules, such as xfs and btrfs, but haven't tested that.

Also, `systemd-tmpfiles` and `reboot` are missing. Without systemd-tmpfiles, `/dev/loop-control` isn't created and `mount-loop` fails (`regressions/rhbz1011907-1165785.sh`). Without `reboot`, exiting `virt-rescue` ends in a kernel panic. Adding all of `systemd` left me without `/etc/resolv.conf`, probably because its `resolvconf` gets picked up by dhcpcd.

Other minor issues:

- `virt-builder-repository` also calls `qemu-img` directly and needs the same wrapping as `virt-sparsify`
- SELinux relabelling is unavailable, unlike in the Fedora appliance. It needs `policycoreutils` in the appliance and `libselinux` in the `buildInputs` of `libguestfs`
- `f2fs-tools`, `exfatprogs` and `sleuthkit` are on upstream's package list and in nixpkgs, but not in the appliance. Might as well keep them consistent unless there's a reason to exclude.
- `guestfs-tools` and `virt-v2v` still don't evaluate on aarch64 because they use the Fedora appliance. Can we default to the nix appliance there?

rough patch of fixes:

```diff
diff --git a/pkgs/by-name/gu/guestfs-tools/package.nix b/pkgs/by-name/gu/guestfs-tools/package.nix
index 76bd6c8c4576..5408467ff795 100644
--- a/pkgs/by-name/gu/guestfs-tools/package.nix
+++ b/pkgs/by-name/gu/guestfs-tools/package.nix
@@ -119,8 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }

-    wrapProgram $out/bin/virt-sparsify \
-      --prefix PATH : ${lib.makeBinPath [ qemu ]}
+    for tool in virt-builder-repository virt-sparsify; do
+      wrapProgram $out/bin/$tool \
+        --prefix PATH : ${lib.makeBinPath [ qemu ]}
+    done
   '';

   passthru.updateScript = gitUpdater {
diff --git a/pkgs/by-name/li/libguestfs-appliance-nix/package.nix b/pkgs/by-name/li/libguestfs-appliance-nix/package.nix
index d775717004f4..1263d6c93b24 100644
--- a/pkgs/by-name/li/libguestfs-appliance-nix/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance-nix/package.nix
@@ -30,6 +30,7 @@
   diffutils,
   dosfstools,
   eudev,
+  systemd,
   file,
   findutils,
   gawk,
@@ -59,7 +60,7 @@
   squashfs-tools,
   strace,
   syslinux,
-  util-linux,
+  util-linuxMinimal,
   xfsprogs,
   xz,
   zerofree,
@@ -90,6 +91,11 @@ let
     dosfstools
     e2fsprogs
     eudev
+    # used by the init script; all of systemd would shadow resolvconf
+    (runCommand "libguestfs-appliance-nix-systemd-tools" { } ''
+      mkdir -p $out/bin
+      ln -s ${systemd}/bin/{reboot,systemd-tmpfiles} $out/bin/
+    '')
     file
     findutils
     gawk
@@ -119,7 +125,9 @@ let
     scrub
     squashfs-tools
     strace
-    util-linux
+    # without udev support: libmount otherwise reads stale fs types from the
+    # udev database when mounting right after mkfs
+    util-linuxMinimal
     xfsprogs
     xz
     zerofree
@@ -136,6 +144,12 @@ let
   requiredModules = [
     # virtio transport
     "virtio_pci"
+    # `udevadm trigger` defaults to action=change, so udev does not autoload
+    # modules for these; supermin puts virtio*.ko in its initrd as well
+    "virtio_console"
+    "virtio_net"
+    "virtio_blk"
+    "virtio_rng"
     # root disk
     "virtio_scsi"
     "sd_mod"
```

---

My concern with the image is that it gets rebuilt whenever any of the 176 store paths in it changes. `linux_6_18` alone was bumped 16 times on master in the last 90 days, and each bump means a new 887 MB image (325 MB with zstd) per architecture. You're right that a 9p share shouldn't expose the whole store, but it doesn't have to. Maybe we can use bwrap to expose only the appliance's closure in a private mount namespace, to QEMU.

I'll open a separate PR for that later, so this doesn't need to block yours.

Disclosure: I used Claude Code (claude-opus-5-6) for the testing, debugging and patch
