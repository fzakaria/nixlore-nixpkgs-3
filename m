From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: Fix openssl build for x86_64-unknown-linux-musl
Date: Mon, 16 Mar 2020 03:22:38 +0000
Message-ID: <82708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82708
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When cross compiling for `openssl` for `musl` nixpkgs configures `openssl` with `linux-generic64` instead of `linux-x86_64`.   Without the `no-asm` option this fails on `x86_64` platforms (I think it skips both the asm and C versions of the functions).  This PR changes it so that even if the `hostPlatform.system` is `x86_64-unknown-linux-musl` (rather than just `x86_64-linux`) `openssl` is configured with `linux-x86_64`.

To reproduce the issue run:
```
nix-build --system x86_64-linux -E '(import ./. {crossSystem = "x86_64-unknown-linux-musl";}).openssl'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82708
base-commit: a077102dfd19edd4f7755d51172a0903d5819f42
