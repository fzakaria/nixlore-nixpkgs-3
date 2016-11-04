From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.mezzanine: fixes #19989
Date: Fri, 04 Nov 2016 12:16:59 +0000
Message-ID: <20152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20152
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`mezzanine` depends on `Django-1.6` that does not support `python>3.3`. But it also depends on `filebrowser_safe` that depens on `self.django` that is actually a `Django-1.10`. I've explicitly overrided `django` for dependent `filebrowser_safe` to get a correct installation error.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Tests:
```sh
[15:01] igor@nixos-pc nixpkgs (master *) $ nix-shell -I nixpkgs=~/nixpkgs -p python33Packages.mezzanine
[15:01] igor@nixos-pc nixpkgs (master *) [nix-shell] % python3
Python 3.3.6 (default, Oct 12 2014, 07:03:57) 
[GCC 5.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import mezzanine
>>> from mezzanine import utils
>>> 
[15:02] igor@nixos-pc nixpkgs (master *) [nix-shell] % exit
[15:02] igor@nixos-pc nixpkgs (master *) $ nix-shell -I nixpkgs=~/nixpkgs -p python34Packages.mezzanine
error: Django-1.6.11 not supported for interpreter python3.4m
(use ‘--show-trace’ to show detailed location information)
[15:02] igor@nixos-pc nixpkgs (master *) ✗ (1) $ nix-shell -I nixpkgs=~/nixpkgs -p python35Packages.mezzanine
error: Django-1.6.11 not supported for interpreter python3.5m
(use ‘--show-trace’ to show detailed location information)
[15:02] igor@nixos-pc nixpkgs (master *) ✗ (1) $ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20152
base-commit: a526207a2067bec3a91255ed5c0aa5902eba1f22
