From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bazel: take into account system wide bazelrc configuration if it exists
Date: Wed, 04 Dec 2019 12:04:22 +0000
Message-ID: <74976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74976
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

closes #70911

This was extracted from https://github.com/NixOS/nixpkgs/pull/73309 to respect separation of concern.

Edit: after a few discussion with @flokli, this PR also refactors a bit of the bazelrc configuration handling:

- the new bazelrc file is generated in its own nix store path. That's cleaner.
- the replacement in the bazel source code is done using a patch, this way a regression will be catched earlier on.
- the wrap of bazel was replaced by entries in the bazelrc file

cc @flokli

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74976
base-commit: f092ee64ae55d5062f344f0da32cae13a94ef187
