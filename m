From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] varnish: Fix compile-time state dir.
Date: Thu, 11 Aug 2016 00:04:52 +0000
Message-ID: <17654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17654
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A bevy of Varnish-related tooling, including builtin tools like `varnishhist` and `varnishstat`, as well as the Varnish plugin for collectd, do not work without this change.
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

Enables other tools like varnishstat.

Tested on my production machines; http://hydra.matador.cloud/ is running this version of Varnish right now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17654
base-commit: c66ca712b9c4af60477b7582f73a14ab975ffda7
