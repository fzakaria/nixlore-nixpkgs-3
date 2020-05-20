From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gazebo: remove
Date: Wed, 20 May 2020 22:40:00 +0000
Message-ID: <88466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88466
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The packages `gazebo{6,7}(-headless)` have had a broken dependency `sdformat` since 2016 66b6c2ce015eda95d9fe89052880fce52a7632c6. They were not marked as broken themselves, but of course they don't build either.
[Searching](https://github.com/NixOS/nixpkgs/search?q=gazebo&unscoped_q=gazebo&type=Issues) for "gazebo" in this repo results in many unrelated issues where they annoyingly turn up as a dependent packages which failed to build.

There are no dependencies for these packages, I think it's safe to remove them.
@pxc

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88466
base-commit: f75d62941d8ad616bfc334ae19d71a0a6677dd19
