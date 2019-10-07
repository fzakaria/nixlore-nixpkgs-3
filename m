From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Mon, 07 Oct 2019 05:20:23 +0000
Message-ID: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There was discussion with @SRGOM  about upgrade on
https://github.com/NixOS/nixpkgs/pull/61348

###### Things done
- [X] Removed patches that was accepted into upstream.
- [X] Fixed linkage error: all modules that is linking with clang tooling libraries should have `-fno-rtti` flag as clang tooling libraries is built with static linkage.
- [X] Updated patch to find clang libc++ includes.
- [X] Added `withClangPlugins` option to make it possible to compile qtc without vendor clang dependency.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

- [X] Additionally tested that clang code model works on test project as i described in https://github.com/NixOS/nixpkgs/pull/61348

###### Notify maintainers

cc @akaWolf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70573
base-commit: ce6364a5ba2897701b08bd0243ec4f470213e234
