From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add many new pythonPackages
Date: Fri, 03 Jan 2020 23:01:28 +0000
Message-ID: <76631.rc362988987@nixpkgs.nixlore.dev>
In-Reply-To: <76631.rc362938332@nixpkgs.nixlore.dev>
References: <76631@nixpkgs.nixlore.dev> <76631.rc362938332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631#discussion_r362988987
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-identity/default.nix b/pkgs/development/python-modules/azure-identity/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mock
> +    msal
> +    msal-extensions
> +    msrest
> +    msrestazure
> +  ];
> +
> +  doCheck = false;

comments have been added above the `doCheck = false;`s in the latest forced-push

I also added tests to the packages in which doing so is possible

```
kamado:~/Documents/nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
From https://github.com/NixOS/nixpkgs
   4f6f0491a4d..0b7b588de24  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3/nixpkgs 0b7b588de246397b6c5e717e68e7015e7a9a0766
Preparing worktree (detached HEAD 0b7b588de24)
Updating files: 100% (20628/20628), done.
HEAD is now at 0b7b588de24 Merge pull request #76904 from ivan/ivan-unmaintain
$ nix-env -f /home/kamado/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit ff892ee1f063b4696a6a94983e0e986509e3cbf3
Updating 0b7b588de24..ff892ee1f06
Fast-forward
 maintainers/maintainer-list.nix                                   | 10 +++++++++
 pkgs/development/python-modules/azure-identity/default.nix        | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix  | 35 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/bandit/default.nix                | 44 ++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/javaobj-py3/default.nix           | 26 +++++++++++++++++++++++
 pkgs/development/python-modules/msal-extensions/default.nix       | 35 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/msal/default.nix                  | 36 +++++++++++++++++++++++++++++++
 pkgs/development/python-modules/names/default.nix                 | 36 +++++++++++++++++++++++++++++++
 pkgs/development/python-modules/oyaml/default.nix                 | 41 +++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/pyjks/default.nix                 | 37 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/pysmb/default.nix                 | 36 +++++++++++++++++++++++++++++++
 pkgs/development/python-modules/requirements-detector/default.nix | 38 +++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/twofish/default.nix               | 33 +++++++++++++++++++++++++++++
 pkgs/development/python-modules/viewstate/default.nix             | 36 +++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix                                | 31 +++++++++++++++++++++++++--
 15 files changed, 525 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/azure-identity/default.nix
 create mode 100644 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix
 create mode 100644 pkgs/development/python-modules/bandit/default.nix
 create mode 100644 pkgs/development/python-modules/javaobj-py3/default.nix
 create mode 100644 pkgs/development/python-modules/msal-extensions/default.nix
 create mode 100644 pkgs/development/python-modules/msal/default.nix
 create mode 100644 pkgs/development/python-modules/names/default.nix
 create mode 100644 pkgs/development/python-modules/oyaml/default.nix
 create mode 100644 pkgs/development/python-modules/pyjks/default.nix
 create mode 100644 pkgs/development/python-modules/pysmb/default.nix
 create mode 100644 pkgs/development/python-modules/requirements-detector/default.nix
 create mode 100644 pkgs/development/python-modules/twofish/default.nix
 create mode 100644 pkgs/development/python-modules/viewstate/default.nix
$ nix-env -f /home/kamado/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3/build.nix
[1 built, 0.0 MiB DL]
34 package were built:
python27Packages.azure-keyvault-nspkg python27Packages.javaobj-py3 python27Packages.msal python27Packages.msal-extensions python27Packages.names python27Packages.oyaml python27Packages.pyjks python27Packages.pysmb python27Packages.twofish python37Packages.azure-identity python37Packages.azure-keyvault-nspkg python37Packages.bandit python37Packages.javaobj-py3 python37Packages.msal python37Packages.msal-extensions python37Packages.names python37Packages.oyaml python37Packages.pyjks python37Packages.pysmb python37Packages.requirements-detector python37Packages.twofish python37Packages.viewstate python38Packages.azure-keyvault-nspkg python38Packages.bandit python38Packages.javaobj-py3 python38Packages.msal python38Packages.msal-extensions python38Packages.names python38Packages.oyaml python38Packages.pyjks python38Packages.pysmb python38Packages.requirements-detector python38Packages.twofish python38Packages.viewstate

$ nix-shell /home/kamado/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3/shell.nix
innovation

[nix-shell:~/.cache/nix-review/rev-ff892ee1f063b4696a6a94983e0e986509e3cbf3]$ 
```
