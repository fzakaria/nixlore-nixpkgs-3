From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Tue, 07 Jan 2020 06:31:52 +0000
Message-ID: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I also added a comment in the packaging code itself, but basically Lwt does sometimes release versions without releasing `lwt_ppx`. In those versions, a broken lwt_ppx package will be in these lwt release tarballs without dev-time helper dependendency declarations stripped (`bisect_ppx`), causing an error building the lwt_ppx package.

Additionally, the versioning scheme for lwt_ppx is different than Lwt's own version; this diff also fixes that.

Tagging Lwt maintainer @aantron for confirmation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @vbgl @Zimmi48 (git history)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77182
base-commit: ddcaa0cd2f20eefbb79818132c3215678d68d260
