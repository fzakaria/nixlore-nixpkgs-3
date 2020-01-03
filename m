From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 18:34:12 +0000
Message-ID: <76631.c570658546@nixpkgs.nixlore.dev>
In-Reply-To: <76631@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#issuecomment-570658546
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh just rebased

```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
From https://github.com/NixOS/nixpkgs
   5aed91512da..4f6f0491a4d  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770/nixpkgs 4f6f0491a4d8d4350b814c0f06198cbace995320
Preparing worktree (detached HEAD 4f6f0491a4d)
HEAD is now at 4f6f0491a4d Merge pull request #76854 from earksiinni/ersin/prl-tools-no-assert-version
$ nix-env -f /home/kamado/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 95c2389b69efed5beac9f55d2c75c7b8b418f770
Updating 4f6f0491a4d..95c2389b69e
Fast-forward
 maintainers/maintainer-list.nix                                    | 10 +++++++++
 pkgs/development/python-modules/azure-identity/default.nix         | 51 +++++++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix   | 33 +++++++++++++++++++++++++++++
 pkgs/development/python-modules/bandit/default.nix                 | 42 +++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/javaobj-py3/default.nix            | 25 ++++++++++++++++++++++
 pkgs/development/python-modules/msal-extensions/default.nix        | 34 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/msal/default.nix                   | 34 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/mysql-connector-python/default.nix | 41 ++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/mysql-connector/default.nix        | 34 ++++++++++++------------------
 pkgs/development/python-modules/names/default.nix                  | 25 ++++++++++++++++++++++
 pkgs/development/python-modules/oyaml/default.nix                  | 32 ++++++++++++++++++++++++++++
 pkgs/development/python-modules/peewee/default.nix                 |  4 ++--
 pkgs/development/python-modules/pyjks/default.nix                  | 36 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/pysmb/default.nix                  | 34 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/requirements-detector/default.nix  | 32 ++++++++++++++++++++++++++++
 pkgs/development/python-modules/twofish/default.nix                | 32 ++++++++++++++++++++++++++++
 pkgs/development/python-modules/viewstate/default.nix              | 27 ++++++++++++++++++++++++
 pkgs/tools/networking/s3cmd/default.nix                            |  2 +-
 pkgs/top-level/python-packages.nix                                 | 33 +++++++++++++++++++++++++++--
 19 files changed, 535 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/azure-identity/default.nix
 create mode 100644 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix
 create mode 100644 pkgs/development/python-modules/bandit/default.nix
 create mode 100644 pkgs/development/python-modules/javaobj-py3/default.nix
 create mode 100644 pkgs/development/python-modules/msal-extensions/default.nix
 create mode 100644 pkgs/development/python-modules/msal/default.nix
 create mode 100644 pkgs/development/python-modules/mysql-connector-python/default.nix
 create mode 100644 pkgs/development/python-modules/names/default.nix
 create mode 100644 pkgs/development/python-modules/oyaml/default.nix
 create mode 100644 pkgs/development/python-modules/pyjks/default.nix
 create mode 100644 pkgs/development/python-modules/pysmb/default.nix
 create mode 100644 pkgs/development/python-modules/requirements-detector/default.nix
 create mode 100644 pkgs/development/python-modules/twofish/default.nix
 create mode 100644 pkgs/development/python-modules/viewstate/default.nix
$ nix-env -f /home/kamado/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770/build.nix
[56 built, 277 copied (766.8 MiB), 166.3 MiB DL]
41 package were built:
python27Packages.azure-keyvault-nspkg python27Packages.javaobj-py3 python27Packages.msal python27Packages.msal-extensions python27Packages.mysql-connector python27Packages.mysql-connector-python python27Packages.names python27Packages.oyaml python27Packages.pyjks python27Packages.pysmb python27Packages.requirements-detector python27Packages.twofish python37Packages.azure-identity python37Packages.azure-keyvault-nspkg python37Packages.bandit python37Packages.javaobj-py3 python37Packages.msal python37Packages.msal-extensions python37Packages.mysql-connector python37Packages.mysql-connector-python python37Packages.names python37Packages.oyaml python37Packages.pyjks python37Packages.pysmb python37Packages.requirements-detector python37Packages.twofish python37Packages.viewstate python38Packages.azure-keyvault-nspkg python38Packages.bandit python38Packages.javaobj-py3 python38Packages.msal python38Packages.msal-extensions python38Packages.mysql-connector python38Packages.mysql-connector-python python38Packages.names python38Packages.oyaml python38Packages.pyjks python38Packages.pysmb python38Packages.requirements-detector python38Packages.twofish python38Packages.viewstate

$ nix-shell /home/kamado/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/457laddwhi2pxrj75l2633b2847j25y2-bash-interactive-4.4-p23-man
  /nix/store/gphsplca5qadv83i3dm93mi9ycrxsipq-bash-interactive-4.4-p23
  /nix/store/n48g3r6h6gjigq4zv4gsa9vzn2hcbfxn-bash-interactive-4.4-p23-doc
  /nix/store/qz1kiqjbwvlyskrbq6ka5d0wij4xx09a-readline-7.0p5
  /nix/store/szwz90jhw59jf2lvpmakb1n32mh1vvsb-bash-interactive-4.4-p23-dev
  /nix/store/wwzj1xb7i7wvhkxnl3gg5253yl9rdlgb-bash-interactive-4.4-p23-info
copying path '/nix/store/n48g3r6h6gjigq4zv4gsa9vzn2hcbfxn-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/457laddwhi2pxrj75l2633b2847j25y2-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/wwzj1xb7i7wvhkxnl3gg5253yl9rdlgb-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/qz1kiqjbwvlyskrbq6ka5d0wij4xx09a-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/gphsplca5qadv83i3dm93mi9ycrxsipq-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/szwz90jhw59jf2lvpmakb1n32mh1vvsb-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
innovation

[nix-shell:~/.cache/nix-review/rev-95c2389b69efed5beac9f55d2c75c7b8b418f770]$ exit
$ git worktree prune
kamado:~/Documents/nixpkgs$
```
