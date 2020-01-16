From: "101100" <101100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Thu, 16 Jan 2020 00:35:47 +0000
Message-ID: <77796.c574923588@nixpkgs.nixlore.dev>
In-Reply-To: <77796@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#issuecomment-574923588
X-GitHub-Login: 101100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` but I can't tell if the output is a "pass":

```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 12 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (12/12), done.
From https://github.com/NixOS/nixpkgs
   3c2e9fa53d2..6d24724adc1  master     -> refs/nixpkgs-review/0
$ git worktree add /home/jasonpheard/.cache/nixpkgs-review/rev-f1ead65a6eef5033b34bd199f69348e07ad353cb-dirty/nixpkgs 6d24724adc1be6a470af80424b9aef3d00288d25
Preparing worktree (detached HEAD 6d24724adc1)
Updating files: 100% (20762/20762), done.
HEAD is now at 6d24724adc1 Merge pull request #77728 from dywedir/skim
$ nix-env -f /home/jasonpheard/.cache/nixpkgs-review/rev-f1ead65a6eef5033b34bd199f69348e07ad353cb-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```
