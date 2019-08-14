From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang: Fix build error on darwin
Date: Wed, 14 Aug 2019 23:01:35 +0000
Message-ID: <66651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66651
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Erlang stopped building on Darwin as a result of https://github.com/NixOS/nixpkgs/pull/64458 (which bumped `MACOSX_DEPLOYMENT_TARGET`). This is because it was hardcoding 10.10 as the detected platform.

Fixes #66644

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @the-kenny @sjmackenzie @couchemar @gleber

---

Build succeeded. I don't have any good way to test erlang offhand, but I did run `result/bin/erl` and got a REPL. I haven't tested the other executables.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66651
base-commit: bc0072305bfb0203c7624cf3a78b0ed533c590fe
