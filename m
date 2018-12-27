From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] material-design-icons: init at 3.2.89
Date: Thu, 27 Dec 2018 15:08:42 +0000
Message-ID: <52969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52969
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package contains thousands of icons to be used in e.g. status bars in minimalist window managers.

It is a bit unfortunate that the name is so close to material-icons, however it is consistent with the project name and how it is present in AUR (ttf-material-design-icons-git)

###### Open questions

- [x] Should be the webfont stuff installed? I have seen few package doing it (comic-neue, unscii) so I have included them as well. However location off woff and svg files is not consistent across packages. I am happy to leave them out.
  _- They are installed in current revision of the commit_
- [x] Somewhat legal issue: Is it OK that upstream incorporated Google's material-icons (Apache-2.0) and  redistributed them under OFL? I know Apache is not copyleft and OFL seams to offer the same guaranties as Apache. AFAIK it should be OK but I did not want this to go unnoticed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
_Happy Holidays everyone!_

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52969
base-commit: 693aee0218021b4207beae11ea4dccfb6bf51c5f
