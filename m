From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add django 1 10
Date: Wed, 03 Aug 2016 07:29:00 +0000
Message-ID: <17473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17473
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Django 1.10 is [out](https://www.djangoproject.com/weblog/2016/aug/01/django-110-released/), this PR uses it as default django version.

Some packages fail `nox-review wip`, but they were broken before this PR. Those are:
- python27Packages.natsort
- python27Packages.searx
- python35Packages.natsort
- python27Packages.python-etcd
- python35Packages.filebrowser_safe
- python35Packages.mezzanine
- python35Packages.detox
- python35Packages.gpsoauth
- python35Packages.python-etcd
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17473
base-commit: 4ba0912a9298667b7f40e199b9648897b5e7237a
