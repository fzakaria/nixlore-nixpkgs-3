From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/slurm: fix default module parameters, update documenation
Date: Thu, 24 May 2018 09:26:33 +0000
Message-ID: <41016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41016
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Slurm's default process tracking facility is now cgroups. However, the lack of the `cgroups.conf` config files, required by slurm, breaks the test. I added the option `procTrackType` to the module, setting the
default to `proctrack/linuxproc`. This enables the minimal example of the test to run again.

This PR follows the idea that a minimal setup configured through nix should be functional.
Integrating `cgroups.conf` requires an additional option in the module, since it is required
to reside in the same directory as `slurm.conf` (will be part of a future PR).

###### Things done

- New option `procTrackType`
- Refer to munge in the description (required to run in the default setting).
- [EDIT]: enable munge by default.
- [EDIT]: added slurm test to release.nix

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
nixos/tests/slurm.nix completes successfully
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41016
base-commit: 5b468ea6b1d8d243847a05bdf5603e8abdfd7b4e
