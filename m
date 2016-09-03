From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install.sh: Create /var
Date: Sat, 03 Sep 2016 17:02:53 +0000
Message-ID: <18266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18266
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**Please also backport**
nixos installer failed to mount /mnt/var/run because /mnt/var was missing.

See [hydra](http://hydra.nixos.org/build/39668984):
```
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > ln: failed to create symbolic link '/mnt/var/run': No such file or directory
```
With this patch the installer tests succeeds
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Got lost in a6670c1a0b8cda8235296900cff950f39f60cf4f

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18266
base-commit: aecefd5579290fedb9a218937ae7c466a5c3874f
