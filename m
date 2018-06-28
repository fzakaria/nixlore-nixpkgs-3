From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.2.0 -> 0.3.0
Date: Thu, 28 Jun 2018 21:40:29 +0000
Message-ID: <42744.c401181973@nixpkgs.nixlore.dev>
In-Reply-To: <42744@nixpkgs.nixlore.dev>
References: <42744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42744#issuecomment-401181973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42744&attempt_id=ed6aba95-5366-49f5-8ce2-43d4e7467e97)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /build/nox-review-op5r62d7: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 96 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/1
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/kcbw11vcv8blwwamc8radxgx07n4c71c-nix-review-0.3.0
```
