From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openjdk11: Update source hashes for aarch64
Date: Thu, 25 Apr 2019 17:14:17 +0000
Message-ID: <60224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60224
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Seems like they replaced the release file.
See: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-486742706
and: https://hydra.nixos.org/eval/1516026?filter=jdk&compare=1516009&full=

I haven't tested it as I don't have an aarch64 build machine and we don't have anything to bootstrap the cross compilation.
But I updated with `pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py` so it should be reasonably safe.

Question: Why does the `jre` on `aarch64` default to `adoptopenjdk` while the `jdk` defaults to Oracle? See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L7459

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60224
base-commit: fc48e74127c08ac44f56f3535dc09648ba5ef57d
