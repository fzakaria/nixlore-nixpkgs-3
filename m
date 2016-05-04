From: "dourvaris" <dourvaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update libmemcached osx sha256 hash
Date: Wed, 04 May 2016 21:00:19 +0000
Message-ID: <15231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15231
X-GitHub-Login: dourvaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a nix guru so not sure if there is something else I'm misssing, but nix was complaining about this hash when building libmemcached on Mac OSX:

`output path ‘/nix/store/851i9vscxj478yl6vv93hv8r6k3pyk5c-libmemcached.rb’ has sha256 hash ‘1gjf3vd7hiyzxjvlg2zfc3y2j0lyr6nhbws4xb5dmin3csyp8qb8’ when ‘1nvxwdkxj2a2g39z0g8byxjwnw4pa5xlvsmdk081q63vmfywh7zb’ was expected
cannot build derivation ‘/nix/store/4ml0r3gr96dkfh6sl2365l5x5ils1s39-libmemcached-1.0.18.drv’: 1 dependencies couldn't be built
`
- changing it seemed to fix the build, could someone more knowledgable see if this is correct
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15231
base-commit: f28b71023cba59ba819b0978ebffa70e3e4d1785
