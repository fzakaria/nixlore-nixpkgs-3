From: "j1r1k" <j1r1k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio module: add extraClientConf option
Date: Mon, 18 Jul 2016 22:19:47 +0000
Message-ID: <17087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17087
X-GitHub-Login: j1r1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently there is no way to modify `/etc/pulse/client.conf` via nix configuration. This PR adds a configuration option to append arbitrary text to this file.

Modification to `client.conf` are required for example to solve compatibility issues of `firejail` with `pulseaudio` (see https://firejail.wordpress.com/support/known-problems/#pulseaudio).
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17087
base-commit: 07fe6fa90e3ba01c415b3ff776c5399744845645
