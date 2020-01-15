From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-flip: 1.1.0.post1 -> 1.2.2
Date: Wed, 15 Jan 2020 20:57:55 +0000
Message-ID: <77788.c574852996@nixpkgs.nixlore.dev>
In-Reply-To: <77788@nixpkgs.nixlore.dev>
References: <77788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77788#issuecomment-574852996
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
From https://github.com/NixOS/nixpkgs
   712bf54f1be..acadaa800b5  master     -> refs/nix-review/0
$ git worktree add /home/kamado/.cache/nix-review/rev-4c14026ff474feca4b709b1def167ab8a1f3d2c3/nixpkgs acadaa800b566f6237d12428044662e9ec942097
Preparing worktree (detached HEAD acadaa800b5)
Updating files: 100% (20762/20762), done.
HEAD is now at acadaa800b5 chrome-token-signing: fix qt runtime error
$ nix-env -f /home/kamado/.cache/nix-review/rev-4c14026ff474feca4b709b1def167ab8a1f3d2c3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4c14026ff474feca4b709b1def167ab8a1f3d2c3
Updating acadaa800b5..4c14026ff47
Fast-forward
 pkgs/development/python-modules/cfn-flip/default.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)
$ nix-env -f /home/kamado/.cache/nix-review/rev-4c14026ff474feca4b709b1def167ab8a1f3d2c3/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/kamado/.cache/nix-review/rev-4c14026ff474feca4b709b1def167ab8a1f3d2c3/build.nix
[1 built, 0.0 MiB DL]
3 package were built:
python27Packages.cfn-flip python37Packages.cfn-flip python38Packages.cfn-flip
```
