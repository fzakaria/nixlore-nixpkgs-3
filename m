From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-flip: 1.1.0.post1 -> 1.2.2
Date: Fri, 17 Jan 2020 03:42:33 +0000
Message-ID: <77788.c575451180@nixpkgs.nixlore.dev>
In-Reply-To: <77788@nixpkgs.nixlore.dev>
References: <77788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77788#issuecomment-575451180
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's nice to see how things converge :)

I just deleted one line in the fluidasserts package

```
nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
^[[6;5~$ git worktree add /home/kamado/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1/nixpkgs 2628f20267d0c917772abc4c0a7c35788a740b31
Preparing worktree (detached HEAD 2628f20267d)
HEAD is now at 2628f20267d topgrade: fix, add darwin Foundation framework (#77700)
$ nix-env -f /home/kamado/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 52b3134101c7e0dce76bb945f2dfef6fb70b43f1
Updating 2628f20267d..52b3134101c
Fast-forward
 pkgs/development/python-modules/cfn-flip/default.nix     | 54 ++++++++++++++++++++++++++++++++++++++++++------------
 pkgs/development/python-modules/fluidasserts/default.nix |  1 -
 2 files changed, 42 insertions(+), 13 deletions(-)
$ nix-env -f /home/kamado/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1/build.nix
[2 built, 0.0 MiB DL]
4 package were built:
fluidasserts python27Packages.cfn-flip python37Packages.cfn-flip python38Packages.cfn-flip

$ nix-shell /home/kamado/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1/shell.nix
innovation

[nix-shell:~/.cache/nix-review/rev-52b3134101c7e0dce76bb945f2dfef6fb70b43f1]$ exit
$ git worktree prune
```
