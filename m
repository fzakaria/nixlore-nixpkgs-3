From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Mon, 04 May 2020 20:59:46 +0000
Message-ID: <86843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As Gerbil releases its v0.16, I have not only tweaked and cleaned up Gerbil support in Nix, but also added support for Gerbil libraries that may depend on each other, including one seed example, `gerbil-utils`.

Questions to reviewers:
- Am I doing the right thing when registering the packages in all-packages? Should the `gerbilPackages` be defined in their own file rather than in gerbil-support.nix ?
- For gerbil libraries, at the moment, I only intend to import "unstable" versions from git, to work with gerbil-unstable. Instead of `gerbilPackages.gerbil-utils-unstable`, should it be `gerbilPackage_unstable.gerbil-utils` or something?
- If I want to later provide some kind of wrapper in NixOS that export a `GERBIL_LOADPATH` and/or `NIX_GERBIL_LOADPATH` for all configured libraries, how do I do that? What about registering libraries for those in `~/.nix-profile` vs `/nix/var/nix/profiles` vs `/run/current-system/sw` ? Just `export GERBIL_LOADPATH=~/.nix-profile/gerbil/lib:/nix/var/nix/profiles/gerbil/lib:/run/current-system/sw/gerbil/lib` ? Should I create an option to enable this environment variable?
- Do I really need to put the version updates in a different commit than the `gerbil-utils` creation? Since the `gerbil-utils` creation is linked to all the nix code changes, is it OK if I put *that one* with them, and otherwise put the v0.16 update in its own *earlier* PR?

Notes:
- Gerbil stable v0.16 is not released quite yet, but will be in the next few days. Gerbil stable will depend on Gambit stable, Gerbil unstable will depend on Gambit unstable, even though in practice it will be the very same code, with only the version number difference.
- I will remove the [WIP] from this PR when Gerbil stable is out *and* reviewers have rubberstamped the general design, if not the actual code.
- At the same time, once the proper way to do it is agreed upon, I may add a dozen more gerbil libraries, by automating an import from the [gerbil directory](https://github.com/vyzo/gerbil-directory).

###### Things done

- Update `gambit-unstable`, `gerbil-unstable`. Create `gerbil-utils`.
- Move the Gambit files from `$out/` to `$out/gambit/` which makes the profile much cleaner
- Move the Gerbil files from `$out/` to `$out/gambit/` which makes the profile much cleaner
- Add support for Gerbil libraries, that may depend on other libraries (tested with an overlay).
- Create `gerbil-support.nix` for that.
- Return to `-O1` by default, but make that easily overridable.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86843
base-commit: 4b4e2b390ae53e1213081504b201a8e0e2e566f7
