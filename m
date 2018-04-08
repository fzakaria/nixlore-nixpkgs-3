From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can NixOS be easier to install into baremetal?
Date: Sun, 08 Apr 2018 21:24:57 +0000
Message-ID: <38499.c379583822@nixpkgs.nixlore.dev>
In-Reply-To: <38499@nixpkgs.nixlore.dev>
References: <38499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38499#issuecomment-379583822
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dollar and two cents from related SLNOS documentation FYI in case
someone is willing to steal something from it.

* Installer
** Diffs
*** NixOS
**** Structural

- SLNOS has boot management (bootable vs. descriptive system
  separation), NixOS does not.

**** Assumptions

- We assume most users have some NixOS/SLNOS infrastructure already and
  want to use it instead of doing everything from scratch. For instance,
  a user has a bunch of NixOS/SLNOS machines and has an almost-working
  NixOS configuration he wants to adapt to the target.
- We assume some users want to keep configuration sources private from
  the target. Hence we require no .nix files on the target's root.
- We try to make installer less impure over nix and system utilities
  because we assume SLNOS will eventually patch all of them and we want
  to bootstrap easily.
- NixOS installer assumes low-memory and tries to minimize memory usage
  by default. We try to minimize build+install time under our
  assumptions by default. In particular, we don't target systems that
  can't nix-instantiate their own configuration right after live system
  boots (this can be done with some hackery, though). If you're
  installing on a low-end router you should add some swap.

**** Notable features

- We have semi-automated partitioning derived from system configuration.
- We support cross-build cross-install.
- We have cruise control.

*** GuixSD
**** Structural

- SLNOS is mostly NixOS, GuixSD is not.

**** Assumptions

- We are not trying to be "user-friendly" in the conventional sense.
- Infrastructure assumptions above.

** Algorithm

- Users boot current-system from CD/USB/Netboot.

- Ask for locale, TZ, keyboard layout, console font.
- Start getty, tty manual.
- Remind users to attach swap.
- Drop to login shell.

Note: this gives a usable rescue system.

- Users clone/mount configuration/nixpkgs git/rsync/etc sources, ssh
  keys, binary caches, other stores, etc.
- Users run `slnos-install`.

- slnos-install (sh -e)
  :  target-system.nix : .nix-file that builds to bootable store-path
  -> build-closure : installer store-path URI
     =(def) current-system.installer
  -> partitioning-script : nullOr path
  : Toposorted, idempotent, script that does setup for any missing
    stuff, fails with an error if the current set of partitions is
    not a superset of what configuration wants. Has no deps, refs
    everything by name, not by store-path.
  -> etc : nullOr path
     =(def) null
  -> IO ()

  - If $0 != build-closure/slnos-install:
    - nix-copy build-closure into the local /nix/store.
    - Reexec into never `slnos-install`.

  - Set PATH = build-closure/bin.

  - nix-instantiate target-system.nix into target-system.drv.
  - Realise derived partitioning-script.
  - Realise /etc/nix, /etc/fstab, and other such files.
  - Create and populate a derived-/etc with said files and stuff from
    the installer itself (e.g. hosts, resolv.conf).

  - If partitioning-script == null:
    - Set etc = derived partitioning-script.
  - Else:
    - Show diff.

  - Similarly for etc.

  - Remind users to save (commit/rsync/etc) their changes.
  - Give users a chance to abort (e.g. to edit files or to commit
    changes).

  - Run partitioning-script.
  - Mount target root.
  - Mount stuff from fstab and --rbind all the things.
  - mount --rbind etc /etc.
  - rsync build-closure/closure to root, register validity.
  - TODO Investigate: we can umount installer's /nix/store
    tmpfs overlay now to free some memory for the build.

  - Chroot.
  - nix-instantiate target-system.nix into target-system.drv.
    (Yes, again. nix.conf has changed.)
  - ready-system = realise target-system.drv.
  - umount /etc.
  - Print a "best effort" warning if not the same arch as ready-system.
  - Run `ready-system/activate-host` (or `activate-cross`) script.
  - Register ready-system in profiles.
  - Run `update-bootloader`, warn (not fail) on errors.

  - Drop to chroot shell.
  - Users do the finishing touches, if any, fix bootloaders, if broken.

  - Cleanup.
