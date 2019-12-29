From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Sun, 29 Dec 2019 10:01:20 +0000
Message-ID: <76631.c569490909@nixpkgs.nixlore.dev>
In-Reply-To: <76631@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#issuecomment-569490909
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @jonringer sure, I just force-updated the PR with your suggestions

```
kamado:~/Documents/nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
From https://github.com/NixOS/nixpkgs
   3d70d4ba0b6..37e1da28748  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f/nixpkgs 37e1da287483eac4a62597c73f31708389bfad19
Preparing worktree (detached HEAD 37e1da28748)
HEAD is now at 37e1da28748 ffmpeg: 3.4.6 -> 3.4.7 (security)
$ nix-env -f /home/kamado/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f
Updating 37e1da28748..bc69cd167bb
Fast-forward
 maintainers/maintainer-list.nix                                    | 10 +++++++++
 pkgs/development/python-modules/azure-core/default.nix             | 37 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-identity/default.nix         | 51 +++++++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-keys/default.nix    | 47 +++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix   | 33 +++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-secrets/default.nix | 47 +++++++++++++++++++++++++++++++++++++++++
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
 pkgs/top-level/python-packages.nix                                 | 37 +++++++++++++++++++++++++++++++-
 22 files changed, 671 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/azure-core/default.nix
 create mode 100644 pkgs/development/python-modules/azure-identity/default.nix
 create mode 100644 pkgs/development/python-modules/azure-keyvault-keys/default.nix
 create mode 100644 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix
 create mode 100644 pkgs/development/python-modules/azure-keyvault-secrets/default.nix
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
$ nix-env -f /home/kamado/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f/build.nix
[1 built, 0.0 MiB DL]
49 package were built:
python27Packages.azure-core python27Packages.azure-identity python27Packages.azure-keyvault-keys python27Packages.azure-keyvault-nspkg python27Packages.azure-keyvault-secrets python27Packages.javaobj-py3 python27Packages.msal python27Packages.msal-extensions python27Packages.mysql-connector python27Packages.mysql-connector-python python27Packages.names python27Packages.oyaml python27Packages.pyjks python27Packages.pysmb python27Packages.requirements-detector python27Packages.twofish python37Packages.azure-core python37Packages.azure-identity python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-nspkg python37Packages.azure-keyvault-secrets python37Packages.bandit python37Packages.javaobj-py3 python37Packages.msal python37Packages.msal-extensions python37Packages.mysql-connector python37Packages.mysql-connector-python python37Packages.names python37Packages.oyaml python37Packages.pyjks python37Packages.pysmb python37Packages.requirements-detector python37Packages.twofish python37Packages.viewstate python38Packages.azure-core python38Packages.azure-keyvault-nspkg python38Packages.bandit python38Packages.javaobj-py3 python38Packages.msal python38Packages.msal-extensions python38Packages.mysql-connector python38Packages.mysql-connector-python python38Packages.names python38Packages.oyaml python38Packages.pyjks python38Packages.pysmb python38Packages.requirements-detector python38Packages.twofish python38Packages.viewstate

$ nix-shell /home/kamado/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f/shell.nix
innovation

[nix-shell:~/.cache/nix-review/rev-bc69cd167bb3d1a3e2a97f6ff15c82b7a5241e8f]$ exit
$ git worktree prune
kamado:~/Documents/nixpkgs$
```
