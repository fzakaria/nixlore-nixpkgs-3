From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.1.2 -> 0.2.0
Date: Sun, 22 Apr 2018 11:54:13 +0000
Message-ID: <39331.c383376043@nixpkgs.nixlore.dev>
In-Reply-To: <39331@nixpkgs.nixlore.dev>
References: <39331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39331#issuecomment-383376043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39331&attempt_id=588deb7e-f8d7-49d0-870c-1dc0ad331fda)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /private/tmp/nix-build-nix-review-0.2.0.drv-0/nox-review-cp5cy4gq: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/bn41yxp2anf2hpjag99n5ib05m3czamr-nix-review-0.2.0
```
