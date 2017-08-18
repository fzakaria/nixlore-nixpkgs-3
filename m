From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.zc_buildout_nix: 2.5.3 -> 2.9.4
Date: Fri, 18 Aug 2017 07:58:21 +0000
Message-ID: <28367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28367
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@cillianderoiste In addition to updating, this overrides possibly pinned versions from those available in the current environment.

If you remember, buildout-nix differs from the original buildout in that it prefers "system packages" over buildout packages: this allows to use hard-to-build python packages from nixpkgs with buildout and also running buildout with only nix-dependencies. My only issue has been the need of manually unpinning the conflicting versions.

With these changes, I can simply

    $ nix-shell -p pythonPackages.ldap pythonPackages.lxml pythonPackages.pillow pythonPackages.pyyaml pythonPackages.python_magic pythonPackages.zc_buildout_nix --run buildout-nix

to get a complex Plone buildout run without needing to think about the pinned versions (in this case still installing most of the packages directly from PyPI using buildout).

Nix-pinned packages can be seen using buildout annote

    $ buildout-nix annotate|grep -i pillow
    Pillow= 3.4.2
         /nix/store/g4p8gi7ygwkcyfj0iqvm4kzq12dvi8af-python2.7-Pillow-3.4.2/lib/python2.7/site-packages

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28367
base-commit: 30815015ba2b9cec5d39d081a7366b99ff0ab0ef
