From: "HenkKalkwater" <HenkKalkwater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.qtgamepad: init at 5.12.7
Date: Wed, 13 May 2020 17:48:24 +0000
Message-ID: <87751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87751
X-GitHub-Login: HenkKalkwater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Qt Gamepad was missing as a Qt module. I do not know many projects which depend on it, but one of my personal ones does.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
       (Since it's a library, there are none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
       (Is there any to update?)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things not done
* Actually trying to build an existing application with this library, since my CMake doesn't behave as it used to on other distros.
* I believe QtGamepad has the option to link against libsdl, but it's not required. This option is not implemented.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87751
base-commit: d5ba826821ae7d895c6385ea99af73c7052e2e79
