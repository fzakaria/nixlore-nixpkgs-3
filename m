From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos system-activation: support activation scripts run in a user context
Date: Thu, 04 Oct 2018 04:15:59 +0000
Message-ID: <47842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47842
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some ```system.activationScripts``` are user specific but are run by root using ```su```. That causes a number of problems:

 - if $HOME is on a dm-crypt volume, ```stage-2-init``` will try to activate the volume (and fail) during boot causing a hang until the user hits escape which isn't obvious if plymouth and KDE is enabled
 - it only works with users defined declaratively and not for those from other sources (LDAP, NIS, local)
 - the script will run for each user even if they are not logged in

There is now ```system.userActivationScripts``` which will be run by a systemd user service when ```$XDG_RUNTIME_DIR/.nixos-activate``` is changed.

We could easily use a different activation mechanism but the file based option chosen here is very straight forward.

I have tried it out here and tested as follows:

1. rebooted with this PR applied
2. there was no hang during boot and no ```stage-2-init``` errors
3. added ```ktorrent``` to ```environment.systemPackages```
4. ran ```nixos-rebuild switch```
5. verified that the user service ```nixos-active.service``` ran and as a consequence ```kbuildsycoca5``` as well
6. verified that ```ktorrent``` is now available in the menu

I haven't gone through all the various activation scripts but there are likely more that should be moved to ```system.userActivationScripts```.

Fixes #47577. Supersedes #45290

Cc: @vcunat @samueldr

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47842
base-commit: 8a4a732e997201bc02d4b5b16756e81b83df797e
