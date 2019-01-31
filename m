From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] WIP: Init mayavi at 4.6.1
Date: Thu, 31 Jan 2019 22:22:52 +0000
Message-ID: <55016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55016
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds the mayavi package. I originally based this on a commit in June 2018 (1d1a4bfb392c7d5d2ca5e0ccd66624b7c9f3aa7e), where the mayavi GUI worked. When I rebased it onto current master, something did break, which now leads to a segmentation fault.

Help is very much appreciated.

Edit:
The segfault seems to be due to some environment impurity (QT maybe?), since it runs fine when inside a `nix-shell -I nixpkgs=$PWD -p python2Packages.mayavi --pure`,
Could probably be fixed via: #54525

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55016
base-commit: 05521bc61b40da18b6169a3ee42f974d8f9f9ad5
