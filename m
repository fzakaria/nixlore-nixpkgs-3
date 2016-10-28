From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.patch: init at 1.16
Date: Fri, 28 Oct 2016 16:49:24 +0000
Message-ID: <19952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19952
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Need this package for `conan` package.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Workable example:

``` sh
[19:10] igor@nixos-pc nixpkgs (patch *) $ nix-shell -I nixpkgs=~/nixpkgs/ -p python35Packages.patch
[19:11] igor@nixos-pc nixpkgs (patch *) [nix-shell] % python3
Python 3.5.2 (default, Jun 25 2016, 21:38:40) 
[GCC 5.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import patch
>>> patch.DIFF
'plain'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19952
base-commit: ce16bb4c0b363fc0b03240f3b83a7c4e52f8113c
