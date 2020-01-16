From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Thu, 16 Jan 2020 17:50:30 +0000
Message-ID: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dash is an open-source framework that creates analytical web apps from Python without writing a single line of javascript (https://dash.plot.ly/). It would be awesome to package it in NixOS!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Manual test
I tested that I could start a simple Dash app:
```shell
$ nix-shell -I nixpkgs=$(pwd) -p python3Packages.dash
$ python app.py
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77837
base-commit: 00787c3f04ba6ecae459c0706391be4f5be61e41
