From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Add many new pythonPackages
Date: Sun, 29 Dec 2019 02:16:42 +0000
Message-ID: <76631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76631
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add many pythonPackages that exist on PyPi and not on nixpkgs

###### Motivation for this change

- Nixpkgs completeness

###### Things done

- Added myself as maintainer
- Enforced Contributing guidelines on three existing packages (refactoring)
- Added new packages at its current stable version

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
kamado:~/Documents/nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-509a25d2cbb870af19cd8646a21be1a7b060cee8-1/nixpkgs 3d70d4ba0b6be256974910e635fadcc0e9579b2a
Preparing worktree (detached HEAD 3d70d4ba0b6)
HEAD is now at 3d70d4ba0b6 nixos/displayManager: fix typo in legacy sessions (#76626)
$ nix-env -f /home/kamado/.cache/nix-review/rev-509a25d2cbb870af19cd8646a21be1a7b060cee8-1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 509a25d2cbb870af19cd8646a21be1a7b060cee8
Updating 3d70d4ba0b6..509a25d2cbb
Fast-forward
 maintainers/maintainer-list.nix                                    | 10 ++++++++++
 pkgs/applications/misc/gcalcli/default.nix                         |  2 +-
 pkgs/applications/networking/gmailieer/default.nix                 |  2 +-
 pkgs/applications/networking/instant-messengers/blink/default.nix  |  2 +-
 pkgs/development/python-modules/alot/default.nix                   |  4 ++--
 pkgs/development/python-modules/azure-core/default.nix             | 35 +++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-identity/default.nix         | 43 +++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-keys/default.nix    | 39 +++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-nspkg/default.nix   | 31 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/azure-keyvault-secrets/default.nix | 39 +++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/bandit/default.nix                 | 38 ++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/beancount/default.nix              |  8 ++++----
 pkgs/development/python-modules/eyed3/default.nix                  |  4 ++--
 pkgs/development/python-modules/gdrivefs/default.nix               |  4 ++--
 pkgs/development/python-modules/goobook/default.nix                |  4 ++--
 pkgs/development/python-modules/graphitepager/default.nix          |  4 ++--
 pkgs/development/python-modules/javaobj-py3/default.nix            | 25 ++++++++++++++++++++++++
 pkgs/development/python-modules/msal-extensions/default.nix        | 34 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/msal/default.nix                   | 34 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/mysql-connector-python/default.nix | 33 +++++++++++++++++++++++++++++++
 pkgs/development/python-modules/mysql-connector/default.nix        | 34 +++++++++++++-------------------
 pkgs/development/python-modules/names/default.nix                  | 25 ++++++++++++++++++++++++
 pkgs/development/python-modules/oyaml/default.nix                  | 32 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/peewee/default.nix                 |  4 ++--
 pkgs/development/python-modules/pushbullet/default.nix             |  4 ++--
 pkgs/development/python-modules/pydrive/default.nix                |  4 ++--
 pkgs/development/python-modules/pyjks/default.nix                  | 34 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/pysmb/default.nix                  | 34 ++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/relatorio/default.nix              |  4 ++--
 pkgs/development/python-modules/requirements-detector/default.nix  | 32 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/thumbor/default.nix                |  4 ++--
 pkgs/development/python-modules/twofish/default.nix                | 32 ++++++++++++++++++++++++++++++
 pkgs/development/python-modules/viewstate/default.nix              | 27 ++++++++++++++++++++++++++
 pkgs/development/python-modules/weboob/default.nix                 |  4 ++--
 pkgs/servers/home-assistant/component-packages.nix                 |  2 +-
 pkgs/servers/mautrix-telegram/default.nix                          |  2 +-
 pkgs/tools/misc/diffoscope/default.nix                             |  2 +-
 pkgs/tools/networking/s3cmd/default.nix                            |  4 ++--
 pkgs/top-level/python-packages.nix                                 | 47 +++++++++++++++++++++++++++++++++++++++------
 39 files changed, 665 insertions(+), 61 deletions(-)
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
$ nix-env -f /home/kamado/.cache/nix-review/rev-509a25d2cbb870af19cd8646a21be1a7b060cee8-1/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-509a25d2cbb870af19cd8646a21be1a7b060cee8-1/build.nix
55 package were built:
python27Packages.azure-core python27Packages.azure-identity python27Packages.azure-keyvault-keys python27Packages.azure-keyvault-nspkg python27Packages.azure-keyvault-secrets python27Packages.google-api-python-client python27Packages.javaobj-py3 python27Packages.msal python27Packages.msal-extensions python27Packages.mysql-connector python27Packages.mysql-connector-python python27Packages.names python27Packages.oyaml python27Packages.pyjks python27Packages.pysmb python27Packages.python-magic python27Packages.requirements-detector python27Packages.twofish python37Packages.azure-core python37Packages.azure-identity python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-nspkg python37Packages.azure-keyvault-secrets python37Packages.bandit python37Packages.google-api-python-client python37Packages.javaobj-py3 python37Packages.msal python37Packages.msal-extensions python37Packages.mysql-connector python37Packages.mysql-connector-python python37Packages.names python37Packages.oyaml python37Packages.pyjks python37Packages.pysmb python37Packages.python-magic python37Packages.requirements-detector python37Packages.twofish python37Packages.viewstate python38Packages.azure-core python38Packages.azure-keyvault-nspkg python38Packages.bandit python38Packages.google-api-python-client python38Packages.javaobj-py3 python38Packages.msal python38Packages.msal-extensions python38Packages.mysql-connector python38Packages.mysql-connector-python python38Packages.names python38Packages.oyaml python38Packages.pyjks python38Packages.pysmb python38Packages.python-magic python38Packages.requirements-detector python38Packages.twofish python38Packages.viewstate

[0.0 MiB DL]
error: build log of '/nix/store/wg0k7wzh1s9vr10dknnzlnmm8i3fszgk-python2.7-google-api-python-client-1.7.6.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/qz88qv9498h1iw20in8gri11fx6aasw5-python2.7-python-magic-0.4.15.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/7mvq1n72ib4yd2c7r94rx1dgmxah37db-python3.7-google-api-python-client-1.7.11.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/vm78sav3drbblq7rfpd6a5c2m9mvpmgg-python3.7-python-magic-0.4.15.drv' is not available
[0.0 MiB DL]
[0.0 MiB DL]
```
logs are not found because those packages are not built, it's just a refactor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76631
base-commit: 0b7b588de246397b6c5e717e68e7015e7a9a0766
