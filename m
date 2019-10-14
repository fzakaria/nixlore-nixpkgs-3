From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ispc: set doCheck to false.
Date: Mon, 14 Oct 2019 18:19:42 +0000
Message-ID: <71134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71134
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The ispc test suite is brittle because it compares results to results computed with C.  This is sensitive to things like non-associative floating point summation, using the x87 FPU, and vagaries of the system math library (functions like `sqrt()` are apparently not guaranteed by IEEE to be bit-exact).

The test suite has caused problems before (#70260) and is causing problems again (#70846).

It makes little sense to refuse to install a compiler because a single test in its test suite fails.  Besides, running the test suite also takes a relatively long time, and there is no guarantee it won't take even longer in the future.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @aristidb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71134
base-commit: 67effde499ffb60da484ebbbd643c6dc69f8eb77
