From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] pygments: add pillow dependency
Date: Sat, 19 May 2018 08:30:48 +0000
Message-ID: <40760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40760
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without pillow, pygmentize fails to create a picture give a source
file with the error:
```
*** Error while highlighting:
PilNotAvailable: Python Imaging Library is required for this formatter
   (file "/nix/store/rd48ryf5yw14c0f4wa30m079lyvxjd4m-python2.7-Pygments-2.2.0/lib/python2.7/site-packages/pygments/formatters/img.py", line 336, in __init__)
*** If this is a bug you want to report, please rerun with -v.
```
The only remaining issue is that the default font may not be installed
on your system, but you can give it a different font via:
```
pygmentize -Ofont_name="Source Sans Pro" -o file.png file.yml
```
###### Motivation for this change

`pygmentize` was not able to generate pictures because of a missing library

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40760
base-commit: fc716e64a7d0ff8c1f94f16c1524242ffb0e18b6
