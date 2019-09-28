From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] friture: init at 0.36
Date: Sat, 28 Sep 2019 15:59:14 +0000
Message-ID: <69864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69864
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `scipy` was not listed in the requirements of `setup.py` in the repository, but the package won't build without it.

###### Motivation for this change
Theoretically, it should be possible to "install" Friture via an AppImage. However, I could not get this to work, neither with `appimage-run` nor `appimageTools.wrapType2` (`OS Error: PortAudio library not found`). Building this package from source requires a lot of machine resources, but at least it works. There are instructions on reducing the package size in `setup.py`, but I tried to keep the build as simple as possible because I'm a complete newbie to building packages.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Maintainers

I could of course try to maintain the package, but I was hesitant to add myself to the maintainers list.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69864
base-commit: 6673ad1996d999c123eb3c3221c64fe06c46b37f
