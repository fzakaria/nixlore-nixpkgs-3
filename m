From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 16:23:16 +0000
Message-ID: <77787.c575230080@nixpkgs.nixlore.dev>
In-Reply-To: <77787@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#issuecomment-575230080
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer 

- solved the default case on fetchPyPi
- added many tests (didn't need to fetch via git, just shipped the tests to pypi)
- upgraded mixpanel, (fortunately it wasn't being used by anyone else, so there is no danger in the upgrade)

thanks for the review, we made some nice changes to the package thanks to it
- https://gitlab.com/fluidattacks/asserts/commit/309d3bf848275beb0ace6b2a978cf224f2a8d81b
- https://gitlab.com/fluidattacks/asserts/commit/a8a2108973eadeb244477c21cb51af92caf9603c
- https://gitlab.com/fluidattacks/asserts/commit/6f626d52821057229ea3f2fd4c2558a13bce4eb6

```
nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
From https://github.com/NixOS/nixpkgs
   33941e49f2f..5a003383fba  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-80d6f0dd41bab75968b08943f1c5e64f108f8f20/nixpkgs 5a003383fbadef7278c3c1a8ec454b9a2f6d8e51
Preparing worktree (detached HEAD 5a003383fba)
Updating files: 100% (20767/20767), done.
HEAD is now at 5a003383fba pythonPackages.pyTelegramBotAPI: Init at 3.6.6 (#65509)
$ nix-env -f /home/kamado/.cache/nix-review/rev-80d6f0dd41bab75968b08943f1c5e64f108f8f20/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 80d6f0dd41bab75968b08943f1c5e64f108f8f20
Updating 5a003383fba..80d6f0dd41b
Fast-forward
 pkgs/development/python-modules/fluidasserts/default.nix | 188 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 pkgs/development/python-modules/mixpanel/default.nix     |  50 +++++++++++++-------
 pkgs/top-level/all-packages.nix                          |   2 +
 pkgs/top-level/python-packages.nix                       |   2 +
 4 files changed, 225 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/fluidasserts/default.nix
$ nix-env -f /home/kamado/.cache/nix-review/rev-80d6f0dd41bab75968b08943f1c5e64f108f8f20/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-80d6f0dd41bab75968b08943f1c5e64f108f8f20/build.nix
[2 built, 0.0 MiB DL]
2 package were built:
fluidasserts python37Packages.mixpanel
```
