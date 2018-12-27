From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.9 -> 2.9.1
Date: Thu, 27 Dec 2018 03:41:58 +0000
Message-ID: <52524.c450066826@nixpkgs.nixlore.dev>
In-Reply-To: <52524@nixpkgs.nixlore.dev>
References: <52524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52524#issuecomment-450066826
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 for the newer version, i'm getting a `CherryPie` related error
```
# nix-shell -p nix-review --run "nix-review pr 52524"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/52524/head:refs/nix-review/1
remote: Enumerating objects: 136, done.
remote: Counting objects: 100% (136/136), done.
remote: Compressing objects: 100% (35/35), done.
remote: Total 137 (delta 97), reused 130 (delta 94), pack-reused 1
Receiving objects: 100% (137/137), 271.39 KiB | 15.08 MiB/s, done.
Resolving deltas: 100% (97/97), completed with 33 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master               -> refs/nix-review/0
 * [new ref]                 refs/pull/52524/head -> refs/nix-review/1
 * [new tag]                 18.09-beta           -> 18.09-beta
$ git worktree add ./.review/pr-52524 984c8431816fbb691709145806e553e7fd61b9c6
Preparing worktree (detached HEAD 984c8431816)
Checking out files: 100% (17895/17895), done.
HEAD is now at 984c8431816 Merge pull request #52895 from ivan/qbittorrent-4.1.5
$ git merge --no-commit 72d3636960f6b9bb0b7b360af236e4beaffd9310
Automatic merge went well; stopped before committing as requested
error: CherryPy-18.0.1 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
https://github.com/NixOS/nixpkgs/pull/52524 failed to build
$ git worktree prune
```
