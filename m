From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: v10.3.2 -> v10.3.4
Date: Wed, 04 Mar 2020 10:09:25 +0000
Message-ID: <80409.c594432993@nixpkgs.nixlore.dev>
In-Reply-To: <80409@nixpkgs.nixlore.dev>
References: <80409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80409#issuecomment-594432993
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased, re-`nix-review`-ed.

```
[cole@xeep:~/code/nixpkgs-azcopy]$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3/nixpkgs 7aa084521b34efd71e9b17728f605011a1565a36
Preparing worktree (detached HEAD 7aa084521b3)
Updating files: 100% (21112/21112), done.
HEAD is now at 7aa084521b3 Merge pull request #81694 from r-ryantm/auto-update/liblouis
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 272b96ce99c46d29e63086f8452fe67c3de209b3
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3/nixpkgs -qaP --xml --out-path --show-trace --meta
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'override'
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'overrideDerivation'
1 package updated:
azure-storage-azcopy (10.3.2 → 10.3.4)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3/build.nix
[4 built, 13 copied (54.9 MiB), 8.4 MiB DL]
1 package built:
azure-storage-azcopy

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-272b96ce99c46d29e63086f8452fe67c3de209b3]$ 

```
