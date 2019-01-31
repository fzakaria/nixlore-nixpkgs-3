From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Thu, 31 Jan 2019 08:02:06 +0000
Message-ID: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Main motivation is to fix extra-container, so it can run declarative NixOS containers on non-NixOS (https://github.com/erikarvstedt/extra-container/issues/1#issuecomment-426211660).

But seriously, there is a real problem with symlinking stuff currently. Let me show an example. Here's a simple container, where we override NixOS version.
```
  containers.custom = {
    autoStart = true;
    config = {
      system.nixos.version = "CUSTOM";
    };
  };
```
Now let's see, if that works:
```
### good
$ sudo nixos-container run custom -- cat /etc/os-release | grep VERSION=
VERSION="CUSTOM (Koi)"

### bad
$ sudo cat /var/lib/containers/custom/etc/os-release | grep VERSION=
VERSION="19.03.git.0652f62 (Koi)"
```
Indeed, in second case `/var/lib/containers/custom/etc/os-release` points to `/etc/static/os-release` of the *host* system, not container! This is wrong, but even worse happens on non-NixOS, where there is no `/etc/static` on the host - container can be created and started, but can't be rebooted.

This builds on top of https://github.com/NixOS/nixpkgs/pull/35364, however, I am not fixing the original problem (allow `machinectl pull-tar` to run NixOS containers). I'll make a separate PR, which builds on top of this (and https://github.com/NixOS/nixpkgs/pull/35364) and makes `/etc` relative symlink for container tarballs.

cc @edolstra
cc @florianjacob as original author
cc @Ekleog @7c6f434c @erikarvstedt as potential interested parties
###### Things done

This makes symlinks relative in host's `/etc` too. Rebuild-switch is handled correctly, and my machine survives multiple reboots. Also, `simple` installer NixOS test passes.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54980
base-commit: 2e760494913ece46019ae5fa49b2ca80f06032fb
