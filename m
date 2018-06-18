From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Correctly importing ZFS pools, and nixos-generate-config perl-ness
Date: Mon, 18 Jun 2018 19:52:59 +0000
Message-ID: <42178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42178
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's a long story, so bear with me for a minute. There's the ZFS pool issue; and then there's what I did in an attempt to fix it.

ZFS pools first.

These, like most volume managers, provide a level of indirection between the underlying device and the filesystem being mounted. `nixos-generate-config` already has a degree of understanding of this, even if just through robust parsing; if you use it, it'll generate segments looking like this:
```
  fileSystems."/home" =
    { device = "rpool/home";
      fsType = "zfs";
    };
```
--which are correctly handled by the rest of NixOS, generating the appropriate systemd units for mounting the filesystem.

Well, in principle. There's one problem: The mapping from device to filesystem is lost, which means systemd won't wait until the device nodes *exist*. There's an attempt to work around that with `udevadm settle`, but this doesn't actually *work*, as on modern systems init may be executed before the devices have even joined the bus. `udevadm settle` only waits until any pending udev events are processed, it doesn't wait for devices it doesn't know about.

I have on multiple occasions (https://github.com/NixOS/nixpkgs/pull/16901 and https://github.com/NixOS/nixpkgs/pull/42087) attempted to fix this, by hacky methods such as sleep loops.

Unfortunately, as I was coding the newest hack, I realized there's a problem with that approach: ZFS will happily import a pool with some missing devices, so long as there's sufficient redundancy for the pool to function. In layman's terms, if you have a simple two-disk mirror, it will still import the pool and let you mount it even if one disk is missing.

This is only natural. Mirroring would be pointless if that wasn't possible. Unfortunately, ZFS will not afterwards re-join the second disk to the pool, unless if the user explicitly asks it to by way of calling `zpool online`.

So, in summary: The practical effect of the wait-loop code is to make it possible that ZFS pools are imported in degraded mode, opening users up to data loss that they weren't expecting. This is *terrible*, and I've spent the last few hours trying to think of a quick fix... without much success. I want to say it's unlikely in practice, but all I can say is I haven't observed the behaviour myself.

I'm not sure how to quickly fix that, in a safe manner that can be backported to -stable. Help?

===

Now, the second issue: Fixing it *properly* requires generating systemd dependencies for the backing devices, in the form of After= dependencies on device units like `dev-disk-by\x2did-nvme\x2deui.0025385871b09294\x2dpart2.device`.

These cannot be generated at build-time, since the build might not be run on the machine the pool exists on. (And it would be a breach of hermeticity.) It could be done at bootloader install time, and that's an option I've considered, though it's also one I feel rather uncomfortable with. Ideally, I'd like the devices to be defined in `hardware-configuration.nix` -- that is what we already do for all non-pooled filesystems, in practice.

Which means that `nixos-generate-config` should be generating this, and I've spent the last two hours trying to make it so. It's not particularly complicated.

...except, nixos-generate-config is written in Perl. I've never learned Perl, and it seems a bad choice for everything but historical reasons.

So would anyone mind terribly if I start the process of converting it to Rust, by way of making at least *this particular* case use a Rust binary?

It won't expand the runtime closure. Rust binaries are statically linked; nothing but glibc is needed at runtime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42178
