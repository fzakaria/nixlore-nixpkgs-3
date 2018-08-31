From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Fri, 31 Aug 2018 23:22:07 +0000
Message-ID: <45889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Current `fetchcargo` behaviour is not sufficient, when sources different from crates.io are used. An example where this makes packaging impossible is #44465.

As a naive change of the code would result in breaking `cargoSha256` all over the place, an additional argument is proposed to turn the new behaviour on.

###### Things done

This introduces `useRealVendorConfig` as a new argument to `buildRustPackage`. Whenever `buildRustPackage` fetches Cargo dependencies and `useRealVendorConfig` is true, `fetchcargo` writes its generated config into the vendor output.

Imho this behaviour should be desirable all the time. A possible migration path is proposed in the commit message.

This should trigger a rebuild in every package using `cargoSha256`.

###### How I tested this

- `nix-build -A rustracer --check`.
- Changed `cargoSha256` of `rustracer`, rebuilt, still wants the old hash.
- `nix-build -A cargo --check`, a package which uses `buildRustPackage` but not `fetchcargo`, same drv as on master.
- Packaged `sequoia-pgp` with `useRealVendorConfig = true`, a package with dependencies from non-crates.io sources.

Pinging @symphorien @madjar @cstrahan @wizeman @globin @Havvy @wkennington

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45889
base-commit: d1c6c32230f29c3136f4a30e2c7ac36f3b000e4b
