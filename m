From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rxvt-unicode-plugins.perls: 2.2 -> 2.3
Date: Fri, 14 Feb 2020 04:56:44 +0000
Message-ID: <80089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80089
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version 2.3 of urxvt-perls adds a useful option to the `keyboard-select` plugin:
```
URxvt.keyboard-select.clipboard: If true, copy to clipboard too
```
meaning pressing `y` or `Return` will yank the selected text into the clipboard in addition to the primary selection.

This version also deprecates the `clipboard` and `url-select` plugins, as versions 9.20 and 9.21 of urxvt made them unnecessary. In the first commit, I removed these plugins, but then thought better of it, as many users are likely still using them, so I added them back in the second commit.
https://github.com/muennich/urxvt-perls/blob/master/deprecated/README.md

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80089
base-commit: 92176bc7c3d3bb063fd2d4a8077e615c444f9398
