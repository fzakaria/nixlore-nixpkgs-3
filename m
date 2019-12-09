From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clojure: 1.10.1.489 -> 1.10.1.492
Date: Mon, 09 Dec 2019 09:52:24 +0000
Message-ID: <75351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75351
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install again default `deps.edn`. `deps.edn` was embedded in clojure jar,
but that change was reverted, see
https://github.com/clojure/brew-install/commit/a34969513fb8f95e541fa4f4b65296c005d76320

Update derivation to produce only one output. Multiple outputs was
introduced by #35140, but I don't think is necessary anymore.

Code was automatically formatted with nixpkgs-fmt

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bendlas @yegortimoshenko

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75351
base-commit: 8bad6c47c1c6c7fcb210ab5d7d64546b595af2af
