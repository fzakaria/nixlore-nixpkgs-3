From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/slurm: add slurmdbd, run daemons as user
Date: Sun, 28 Oct 2018 14:23:31 +0000
Message-ID: <49348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49348
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
One more step to bring Slurm to its full potential on NixOS. The major changes in this PR are to run the slurm controller as normal user (instead of root) and an extension of the module for the database daemon.

The options `nodeName` and `partitionName` are now sets of strings instead of string, which reflects that there can be more than one entry for those options.

The `slurmctld` dump all its files directly `/var/spool`. This has been fixed by setting the default `StateSaveLocation` to `/var/spool/slurmctld`.

CC @veprbl @lsix

###### Things done
* Run `slurmctld` and `slurmdbd` as user 'slurm' by default (new option `services.slurm.user`).
* Added service for `slurmdbd` (new options `services.slurm.dbdserver.[enable,dbdHost,extraConfig]`)
* Add test for `slurmdbd` to `nixos/tests/slurm.nix`
* Fix `StateSaveLocation` (new option `services.slurm.stateSaveLocation`)
* Make  `nodeName` and `partitionName`  sets of strings
* Document all incompatible changes in the release notes

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
`nixos/tests/slurm.nix` succeeds
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49348
base-commit: a6fa5bd936a03b8453e75d4ac019b8faeabd0587
