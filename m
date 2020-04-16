From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Thu, 16 Apr 2020 15:54:48 +0000
Message-ID: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update sky (Skype for Business client)

##### WIP

Current state of this PR:

- :heavy_check_mark: compiles (with `NIXPKGS_ALLOW_UNFREE=1`)
- :heavy_check_mark: runs
- :x: starts itself in an endless loop :scream:

###### Motivation for this change

The previously fetched version of the `.deb` file isn't being offered anymore by RedTel, or at least it's not available at that URL, and it's also not listed at any of these:
- https://www.tel.red/linux/old/
- https://www.tel.red/beta
- https://www.tel.red/repos/ubuntu/pool/non-free/

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85381
base-commit: 9d6d4f848be4d8f750647b7b1a765e13dc75216c
