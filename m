From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 10:28:00 +0000
Message-ID: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is the first batch of `python-packages.nix` cleanup as discuss [here](https://github.com/NixOS/nixpkgs/issues/25375#issuecomment-315313691).

###### Things done

- [X] Tested using sandboxing : [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution :  tested using [this](https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315525672) scripts
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Additional information

`altair` and `pygame_sdl2` failed to build on python 3.6 **before** this PR, I test against upstream/master 

Try to run following command on your system, if there is no error please reply to me so I can fix them.

    $ nix-shell -p python36Packages.altair
    $ nix-shell -p python36Packages.pygame_sdl2

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27379
base-commit: 78fc7269be11dbe85921a5d40ff9d526cdf7ea6e
