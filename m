From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] clickhouse: enable for darwin
Date: Fri, 07 Jun 2019 22:52:44 +0000
Message-ID: <62843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62843
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~A draft, because this sits on top of https://github.com/NixOS/nixpkgs/pull/62335 - direct any attention about the `re2` changes to that PR.~
###### Motivation for this change
With a little effort, `clickhouse` builds and appears to work on darwin.

The main issue is that it wants to be built with gcc (specifically gcc8) rather than clang, and therefore any c++-linked libraries have to be built with gcc too. This is largely achieved through `stdenv`-overriding, but in the case of `boost` requires a minor alteration. I think this is worth it, though - because a gcc-built boost is a valid thing a user might have need of.

The package overrides are only conditionally applied where needed, because I didn't want to cause linux builds to require these packages to be built specifically with gcc *8* rather than the default.

Tested on macos 10.13.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62843
base-commit: c5194a2c550194f63b8dab63b66cef1e865d270e
