From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] significantly reduce size of bootstrap gcc and binutils
Date: Tue, 06 Mar 2018 17:32:09 +0000
Message-ID: <36383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36383
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
* gcc: drop LTO support in GCC
* binutils: don't include support for "all targets"

stdenv bootstrap will build more feature-complete versions
of these anyway, and they require significant space.

On x86_64-musl bootstrap tarball, here's the difference:

* compressed: 28M -> 20M
* uncompressed: 201M -> 119M

Which brings them back to around what the sizes were
when I last generated the bootstrap tarball
(using gcc6, some time early 2018)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've tested the resulting bootstrap tools are sufficient for bootstrapping
a new stdenv, after which they shouldn't have any impact anyway :).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36383
base-commit: 7e5fd3653a44078cfa81d817aeded075ba83102f
