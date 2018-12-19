From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Wed, 19 Dec 2018 16:19:30 +0000
Message-ID: <52524.c448654271@nixpkgs.nixlore.dev>
In-Reply-To: <52524@nixpkgs.nixlore.dev>
References: <52524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52524#issuecomment-448654271
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam thanks for the help, but with this script, i'm still having an error
```
# git clone https://github.com/stephengroat/nixpkgs -b patch-2 && cd nixpkgs
# nix-shell -p nix-review --run "nix-review pr 52524"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/52524/head:refs/nix-review/1
remote: Enumerating objects: 58, done.
remote: Counting objects: 100% (58/58), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 92 (delta 54), reused 56 (delta 54), pack-reused 34
Unpacking objects: 100% (92/92), done.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master               -> refs/nix-review/0
 * [new ref]                 refs/pull/52524/head -> refs/nix-review/1
 * [new tag]                 18.09-beta           -> 18.09-beta
$ git worktree add ./.review/pr-52524 c5ef5c9137deeded568fd8ca1bf6754a59abc437
Preparing worktree (detached HEAD c5ef5c9137d)
Checking out files: 100% (17870/17870), done.
HEAD is now at c5ef5c9137d python.pkgs.cherrypy: disable on python2
$ git merge --no-commit 72d3636960f6b9bb0b7b360af236e4beaffd9310
Automatic merge went well; stopped before committing as requested
error: CherryPy-18.0.1 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
https://github.com/NixOS/nixpkgs/pull/52524 failed to build
$ git worktree prune
```
