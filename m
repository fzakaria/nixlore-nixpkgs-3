From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.asyncssh: 1.15.1 -> 1.16.1, fixing build with some caveats around ec25519 support
Date: Wed, 01 May 2019 00:27:43 +0000
Message-ID: <60553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60553
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This "fixes" the build of `asyncssh` mostly through bumping the version. The thing that broke `asyncssh` was its move in `1.15.1` to depending on openssl 1.1.x for its ec25519 support. The default `cryptography` and `pyopenssl` packages are of course built with openssl 1.0.x, so this caused test failures. `1.16.1` added skip-checks to allow the tests to still pass without ec25519 support.

But of course this means that the package, built against the default `cryptography` and `pyopenssl` packages, **won't** support ec25519, which sucks. But the only way of enabling that support is by using overridden versions of those packages which would of course produce collisions against any packages using the default versions of those dependencies. Which is quite a lot of them.

Sooo... I thought it best not to do that by default, settling for supplying an "easy route" for those needing ec25519 support - overriding the `openssl` argument with a 1.1.x version should cause all of the required overriding to happen, while in the normal case the `.override`s don't end up affecting the output hash and so there should be no duplicate packages produced.

Phew. _That_ was a fun evening.

cc @worldofpeace

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60553
base-commit: 06041661f88478e6ff67821819ab8803a5c67e16
