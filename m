From: "borisbabic" <borisbabic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] virtscreen: init at 0.3.1
Date: Sun, 06 Jan 2019 01:36:13 +0000
Message-ID: <53472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53472
X-GitHub-Login: borisbabic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add [virtscreen](https://github.com/kbumsik/VirtScreen), a tool to help use another device (ex. tablet) as an external display over vnc. 
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Along with virtscreen this pull request also adds a dependency, [Quamash](https://github.com/harvimt/quamash). 

I'm not sure if I packaged it the best way. It depends on one of pyqt4/pyqt5/pyside and won't build without one of them and I'm not sure if I handled that in the best way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53472
base-commit: 7226ab90843f8cb366f0e6f90ba16e8214e19bdb
