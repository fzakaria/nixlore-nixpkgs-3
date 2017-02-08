From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compilers/ghcjs/base.nix: Take ghcjsNodePkgs as argument
Date: Wed, 08 Feb 2017 23:27:04 +0000
Message-ID: <22574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22574
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When using `pkgs/development/compilers/ghcjs/base.nix` from outside `nixpkgs`, the paths mentioned in `ghcjsNodePkgs` don't resolve correctly, so it's necessary to provide a mechanism for overriding those paths somehow, instead of hardcoding the paths as we currently do. Moreover, this allows for the customization of `ghcjsNodePkgs` itself, which, again, is useful when working on a custom GHCJS version outside the `nixpkgs` tree. 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22574
base-commit: 3e7dffd2b355d37678cc7109803eea412bef5b28
