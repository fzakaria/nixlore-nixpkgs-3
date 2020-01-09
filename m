From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint-plugin-utils: init at 0.6
Date: Thu, 09 Jan 2020 20:11:24 +0000
Message-ID: <77391.c572734462@nixpkgs.nixlore.dev>
In-Reply-To: <77391@nixpkgs.nixlore.dev>
References: <77391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77391#issuecomment-572734462
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-review HEAD
usage: /nix/store/bcs73c29wcdgqmnfkgiwahylz38qhr38-nix-review-2.1.0/bin/nix-review
       [-h] {pr,rev,wip} ...
/nix/store/bcs73c29wcdgqmnfkgiwahylz38qhr38-nix-review-2.1.0/bin/nix-review: error: argument subcommand: invalid choice: 'HEAD' (choose from 'pr', 'rev', 'wip')
kamado:~/Documents/nixpkgs/pythonPackages.pylint-plugin-utils$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e/nixpkgs 0726ab30f678988e8059c59734ee9c61e5980e1c
Preparing worktree (detached HEAD 0726ab30f67)
HEAD is now at 0726ab30f67 python3Packages.pandas: fix tests
$ nix-env -f /home/kamado/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 3e70ca8f2a7d5d367733b06cccb729e3711c664e
Updating 0726ab30f67..3e70ca8f2a7
Fast-forward
 pkgs/development/python-modules/pylint-plugin-utils/default.nix | 38 ++++++++++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix                              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylint-plugin-utils/default.nix
$ nix-env -f /home/kamado/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e/build.nix
[1 built, 0.0 MiB DL]
2 package were built:
python37Packages.pylint-plugin-utils python38Packages.pylint-plugin-utils

$ nix-shell /home/kamado/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e/shell.nix
innovation

[nix-shell:~/.cache/nix-review/rev-3e70ca8f2a7d5d367733b06cccb729e3711c664e]$ exit
$ git worktree prune
```
