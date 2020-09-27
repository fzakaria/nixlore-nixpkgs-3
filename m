From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Sun, 27 Sep 2020 16:58:59 +0000
Message-ID: <80038.c699660256@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-699660256
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally ~found~ took the time to extract the [comments on our patches](https://github.com/flokli/nixpkgs/commit/0e66f6b60f5f2fa6d07579a06b8d0b31b349cf25), and update them:


## [0001-Start-device-units-for-uninitialised-encrypted-devic.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch)
This only removes a single udev rule from `99-systemd.rules`.
I don't fully understand what this was supposed to fix, and also heard rumours that's also an upstream discussion.
Given NixOS' systemd recently gained cryptsetup support, it should certainly be revisited (if it's still applicable)

## [0002-Don-t-try-to-unmount-nix-or-nix-store.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch)
This adds `/nix` and `/nix/store` to the list of "extrinsic" and nonumountable
paths. It seems similar behaviour could be archieved if `/nix` and `/nix/store`
would be present in `/etc/fstab` with a `x-initrd` option - needs to be verified, though.

## [0003-Fix-NixOS-containers.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0003-Fix-NixOS-containers.patch)
The commit message says that NixOS containers bind-mount the init script into
the container by `systemd-nspawn`, and some check routine inside nspawn checks
for it (or is it `/etc/os-release`?) being present before doing the bind mount.

It's not entirely certain if this was a bug once and got fixed in the meantime.
If it isn't fixed yet, it should probably be fixed upstream, and if checking
for bind mounts would become too complicated, upstream would be fine with some
sort of a command line argument to disable that check.

Simply patching these checks out entirely is not what we should do.

## [0004-Look-for-fsck-in-the-right-place.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0004-Look-for-fsck-in-the-right-place.patch)
There have been quite some refactorings going on recently in systemd w.r.t
discovering `mkfs.*`/`mkswap` from `$PATH`.

Given these calls are dispatched through `systemd-makefs` (and we could add an
override unit file setting `PATH`), we should be able to fix finding these
tools, without adding it to the runtime closure of the package itself.

Same could apply for `fsck`, which seems to be dispatched via
`systemd-fsck@.service` - So we could just send a PR upstream to make this use
`find_executable` as well - and set `PATH` in an override unit.

## [0005-Add-some-NixOS-specific-unit-directories.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0005-Add-some-NixOS-specific-unit-directories.patch)
Some of the removals here are mostly insignificant "performance optimizations"
we don't necessarily need to do - especially given we're applying them
consistently across the whole codebase (and docs).

The addition of `/nix/var/nix/profiles/default/lib/systemd/{user,system}` would
need to be kept to allow for using `systemctl` to manage packages installed via
`nix-env -i` (even though I personally find it a bit odd, especially on NixOS,
where most units shipped with packages need some tweaking anyways, and
configuring them declaratively through the module system seems much easier.

The Dysnomia-specific path `/etc/systemd-mutable/system` should probably be
moved into a separate derivation, which can be set by `systemd.package`.

Maybe both Dysnomia and `nix-env -i` scenarios be solved more elegantly by
some activation script that essentially just places symlinks in
`/run/systemd/system` as well - to be investigated.

## [0006-Get-rid-of-a-useless-message-in-user-sessions.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0006-Get-rid-of-a-useless-message-in-user-sessions.patch)
This seems to workaround some (superfluous? annoying?) log lines about
mountpoints below `/nix` being shown.

We'd need to check if that's a side-effect of
`0002-Don-t-try-to-unmount-nix-or-nix-store.patch`, or something useful
upstream too.

## [0007-hostnamed-localed-timedated-disable-methods-that-cha.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0007-hostnamed-localed-timedated-disable-methods-that-cha.patch)
This lets above tools immediately bail out if you want to change something that
might be specified through NixOS configuration, and read-only files.

Most of the code afterwards should still provide somewhat meaningful error
messages about files being read-only (and if it doesn't, it should be fixed upstream)

Once the upstream code does handle it nicely, we could drop this patch.

## [0008-Fix-hwdb-paths.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0008-Fix-hwdb-paths.patch)
Removes a bunch of (FHS) lookup paths from systemd, not sure about what it
fixed.
There might have been a circular dependency between `out` and `lib` outputs.


## [0009-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0009-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch)
Would need to be kept, of some sort, given we don't assemble things in `/usr/share`.

Interestingly, this also patches documentation, contrary to
`0005-Add-some-NixOS-specific-unit-directories.patch`.

We might be able to upstream a patch making `/usr/share/zoneinfo` configurable
from meson, and then just set option to `/etc/zoneinfo` in `mesonFlags`.

## [0010-localectl-use-etc-X11-xkb-for-list-x11.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0010-localectl-use-etc-X11-xkb-for-list-x11.patch)
Same here, changes `{/usr/share -> /etc}/X11/xkb/rules/base.lst`.
Probably adding a meson flag upstream is also possible.

## [0011-build-don-t-create-statedir-and-don-t-touch-prefixdi.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0011-build-don-t-create-statedir-and-don-t-touch-prefixdi.patch)
This could probably become unnecessary by setting `DESTDIR` to an empty string.
Also, ask upstream: why is this part of the build system, and not created on boot?

## [0012-Install-default-configuration-into-out-share-factory.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0012-Install-default-configuration-into-out-share-factory.patch)
~~This should probably just be `DESTDIR`. TODO: follow-up with @Mic92 and @andir~~

## [0013-inherit-systemd-environment-when-calling-generators.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0013-inherit-systemd-environment-when-calling-generators.patch)
Maybe I misunderstand something else from what this is doing, but this could
probably be solved by setting `PATH` in override units for `systemd-makefs` and
friends as explained in `0004-Look-for-fsck-in-the-right-place.patch`.

## [0014-add-rootprefix-to-lookup-dir-paths.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0014-add-rootprefix-to-lookup-dir-paths.patch)
We'd probably need to keep this patch. It'd be good to see what else relies on
it, though.

## [0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch)
This might be useful upstream as well, and once it's added to the docs could be
easily upstreamed.

## [0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0016-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch)
Same as `0015-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch`.
Easy upstreamable.

## [0017-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0017-kmod-static-nodes.service-Update-ConditionFileNotEmp.patch)
Pretty NixOS-specific.

## [0018-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch](https://github.com/NixOS/nixpkgs/blob/3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3/pkgs/os-specific/linux/systemd/0018-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch)
I'd love for this to be configurable from meson, but it seems [systemd currently
is pretty much tied to FHS paths](https://github.com/systemd/systemd/issues/16747#issuecomment-674539453), so as long as
there's no upstream push on making this more configurable, we probably need to
ship that patch downstream.
