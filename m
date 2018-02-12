From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] conda: init at miniconda3 4.3.31
Date: Mon, 12 Feb 2018 05:11:46 +0000
Message-ID: <34872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34872
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This takes the work done in PR #26443, which itself was a derivative work from
PR #26245, and adds a few improvements, including:
- Upgrading to the latest miniconda3 installer script
- Adding meta information for licenses, homepage, maintainers
- Removing unnecessary emacs and git packages
- Compact the expressions and docs a little
- Rename the FHS script to conda-shell, to more consistently match conda-install and also be more easily discoverable with tab-complete
- More consistently naming the installer miniconda3, in case we someday want to support miniconda.

On the last point, I don't think we really need to give a miniconda2 option, or
at least it isn't a high priority; conda itself can install and manage conda
environments and pythons, so AFAICT a miniconda2 install would just save a small
amount of download bandwidth when someone who wants exclusively python2 adds a
python2 environment.

CC @fridh @jluttine @layus

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34872
base-commit: 9553ca5bb6c01bb72421eb85932feb753c3ec3de
