From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesa: build with meson
Date: Fri, 22 Feb 2019 16:30:00 +0000
Message-ID: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Wanted to try iris.

Builds fine on top of 5f2252cc6afc433616f4291215c56dfac28cdc51 with #56261 and b9392ac9a6bf80f4d4a921944436ff79eb495980 for iris, and 4d5295e6c96adc3bcf34687776cde52a8b09ec3c and 6f9a7f05cf6819ae1fe3a2b58cb693ff80b67b82.

`radeon` doesn't seem to exist anymore.

`.la` files don't seem to be present anymore.
`$out/lib/pkgconfig` exists during `postInstall` but is only moved to `$dev/lib/pkgconfig` in `fixupPhase`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

[1] https://gitlab.freedesktop.org/mesa/mesa/blob/master/meson.build#L208

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56199
base-commit: 24fea40d9216342364700878211d0ae7c371626c
