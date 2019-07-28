From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc: _CS_PATH aka $(getconf PATH) should end in default profile directory
Date: Sun, 28 Jul 2019 17:03:49 +0000
Message-ID: <65512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65512
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Bug description and context**
[`_CS_PATH`](http://pubs.opengroup.org/onlinepubs/9699919799/functions/confstr.html) (and thus the output of the command `[getconf](http://pubs.opengroup.org/onlinepubs/9699919799/utilities/getconf.html) PATH`) is supposed to contain a hard-coded default path that is guaranteed to find all POSIX standard utilities. This is not exclusive; it is OK if it finds other things there as well. But any POSIX standard utility found must be a known-good system version.

The POSIX standard's idea with this is that shell scripts and other programs that invoke commands can set their `$PATH` to this system default value if they care about security and want to be sure to use only known-good system utilities and not anything a local user might have overridden in their own`$PATH`.

The current value is:

    /run/current-system/sw/bin:/bin:/usr/bin

There are two problems with this.

1. `/bin` and `/usr/bin` should be removed, as NixOS package management never puts anything there. These just have two extra symlinks to `sh` and `env` for compatibility with commonly used hashbang paths in scripts, and they are already found in `/run/current-system/sw/bin`. Anything else dropped in `/bin` or `/usr/bin` under the name of a standard utility would almost certainly be bogus.

2. The default profile binaries directory `/nix/var/nix/profiles/default/bin` is not in it. This is a problem because the default NixOS installation (at least on the VirtualBox demo image) lacks several mandatory standard POSIX utilities, such as `bc`, `file`, `vi`, and probably more. The command recommended by the system's error message for a missing command to install a missing package *foo* is `nix-env -iA nixos.foo`. When this is done as root, the corresponding binaries are installed for all users in `/nix/var/nix/profiles/default/bin`. I realise it would be more correct to edit `/etc/nixos/configuration.nix` and rebuild the system to install these commands in `/run/current-system/sw/bin` instead, but `nix-env -iA` is much quicker/easier as well as recommended by the error message, so this will be route most admins will take to install missing standard utilities for their users. Therefore, the default profile binaries directory should be added  to `_CS_PATH` – at the end, so it won't be possible to override any system default packages already present.

So `_CS_PATH` and the output of `getconf PATH` should be changed to:

    /run/current-system/sw/bin:/nix/var/nix/profiles/default/bin

**To reproduce**
Steps to reproduce the behaviour, on a default system (without `bc`):
1. `sudo nix-env -iA nixos.bc`
2. `PATH=$(getconf PATH)`
3. `bc`

**Expected behaviour**
The system-wide `bc` POSIX standard utility is run (as opposed to none, or any other command called `bc` that a user might have in their profile or elsewhere in their `$PATH`).

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.60, NixOS, 19.03.173193.112f522d48c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173193.112f522d48c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65512
