From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herbstluftwm: 0.7.0 -> 0.7.1
Date: Mon, 27 Aug 2018 10:09:17 +0000
Message-ID: <45669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45669
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

Note that commit https://github.com/herbstluftwm/herbstluftwm/commit/e5a52f2de0900277767c6ce6e10b5911e448e2fc introduces a new variable `FISHCOMPLETIONDIR` in `config.mk`, thus a new line in patchPhase is needed. The package does not seem to have been tested with a non-standard PREFIX (or it was, but `mkdir /usr/share/fish/vendor_completions.d` worked on a non-Nixos system), which anyway does not seem to be a priority (https://github.com/herbstluftwm/herbstluftwm/pull/107 is opened since 1 year).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45669
base-commit: 831ecca60f9ba0c9563cc4e0e67387f32197c8e3
