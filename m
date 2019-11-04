From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs melpaStablePackages.forge missing git dependency
Date: Mon, 04 Nov 2019 12:41:47 +0000
Message-ID: <72776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72776
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The Emacs `forge` package in `melpaStablePackages` fails to build in `emacsWithPackages` due to a missing dependency on `git`.

This does not affect `melpaPackages` which does have that dependency explicitly added.

**To Reproduce**

On nixpkgs master branch:

```
~/git/nixpkgs$ nix-build -E 'with import ./. {}; emacsWithPackages (epkgs: epkgs.melpaStablePackages.forge)'
...
Compiling /nix/store/028b5blhak5hrl569c0cfy83j73qsxd4-emacs-forge-0.1.0/share/emacs/site-lisp/elpa/forge-0.1.0/forge.el...
Done (Total of 18 files compiled, 2 skipped)
Searching for program: No such file or directory, git
builder for '/nix/store/7b8ack7nz35l2bcw5izy65pn55sm8wq5-emacs-forge-0.1.0.drv' failed with exit code 255
cannot build derivation '/nix/store/xvfjnbac104j9m9apjaapiplfrfcljwi-emacs-with-packages-26.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xvfjnbac104j9m9apjaapiplfrfcljwi-emacs-with-packages-26.3.drv' failed
```

**Expected behavior**

I expect this failing command should work as with `melpaPackages`:

```
$ nix-build -E 'with import ./. {}; emacsWithPackages (epkgs: epkgs.melpaPackages.forge)'
/nix/store/3fncfh1jrg99zf5g1qlg62kb3qyqb6s9-emacs-with-packages-26.3
```

**Metadata**

```
$ nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-1052-aws, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(ubuntu): `""`
 - nixpkgs: `/home/ubuntu/git/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: emacsPackages.melpaStable.forge
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72776
