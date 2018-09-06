From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] default.nix: More thoroughly explain the macOS upgrade process
Date: Thu, 06 Sep 2018 21:00:53 +0000
Message-ID: <46207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46207
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The install instructions broke an IRC user, `floop`'s setup and was pretty frustrating.
```
error: evaluation aborted with the following error message: '
This version of Nixpkgs requires Nix >= 2.0, please upgrade:

- If you are running NixOS, `nixos-rebuild' can be used to upgrade your system.

- If you have a multi-user Nix installation on macOS, update Nix by running:

      sudo -i nix-store -r /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1;
      sudo -i /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1/bin/nix-env --uninstall nix
      sudo -i /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1/bin/nix-env -i /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1
      sudo launchctl unload /Library/LaunchDaemons/org.nixos.nix-daemon.plist
      sudo launchctl load /Library/LaunchDaemons/org.nixos.nix-daemon.plist

    if you have done that and still see this error message, also run:

      /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1/bin/nix-env -i /nix/store/lc3ymlix73kaad5srjdgaxp9ngr1sg6g-nix-2.1.1

- If you installed Nix using the install script (https://nixos.org/nix/install),
  it is safe to upgrade by running it again:

      curl https://nixos.org/nix/install | sh

For more information, please see the NixOS release notes at
https://nixos.org/nixos/manual or locally at
/home/grahamc/projects/nixpkgs/doc/manual/release-notes.

If you need further help, see https://nixos.org/nixos/support.html
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46207
base-commit: 56a605c8b9bce331bd562778b8f56cd957a8c90f
