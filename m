From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-review: xml.etree.ElementTree.ParseError: no element found: line 81451, column 0
Date: Wed, 29 Jan 2020 22:08:23 +0000
Message-ID: <78785.c579983579@nixpkgs.nixlore.dev>
In-Reply-To: <78785@nixpkgs.nixlore.dev>
References: <78785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78785#issuecomment-579983579
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me:
```
% nix-review pr 78784
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/78784/head:refs/nixpkgs-review/1
remote: Enumerating objects: 524, done.
remote: Counting objects: 100% (524/524), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 734 (delta 521), reused 521 (delta 521), pack-reused 210
Receiving objects: 100% (734/734), 373.91 KiB | 12.89 MiB/s, done.
Resolving deltas: 100% (562/562), completed with 227 local objects.
From https://github.com/NixOS/nixpkgs
   8c651aa852c..af9bb2af8f0  master               -> refs/nixpkgs-review/0
 + 07fb9944a86...6bd06d96b18 refs/pull/78784/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/veprbl/.cache/nixpkgs-review/pr-78784/nixpkgs af9bb2af8f01a1638bbd2f57b60df494ac0720e9
Preparing worktree (detached HEAD af9bb2af8f0)
Updating files: 100% (20862/20862), done.
HEAD is now at af9bb2af8f0 Merge pull request #78328 from mkg20001/pkg/cinnamon-control-center
$ nix-env -f /home/veprbl/.cache/nixpkgs-review/pr-78784/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 6bd06d96b18032f38531d3f424a95081c85f9979
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/veprbl/.cache/nixpkgs-review/pr-78784/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/veprbl/.cache/nixpkgs-review/pr-78784/build.nix
[5 built, 35 copied (440.8 MiB), 105.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/78784
1 package built:
lego

% readlink `which nix-review`
/nix/store/c0h5vgxmzqij44gndw6s46q7gmwmchbd-nixpkgs-review-2.1.1/bin/nix-review
```
