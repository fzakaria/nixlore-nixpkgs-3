From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: init at 0.1.0
Date: Wed, 04 Apr 2018 13:48:38 +0000
Message-ID: <38430.c378606005@nixpkgs.nixlore.dev>
In-Reply-To: <38430@nixpkgs.nixlore.dev>
References: <38430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38430#issuecomment-378606005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38430&attempt_id=0c3da6bf-54af-4296-a48c-914a245975eb)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge hash2 --no-commit
Building in /tmp/nix-build-nix-review-0.1.0.drv-0/nox-review-e4jdkaj4: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/2kc307z9vkrkix937grxsigmj60djk52-nix-review-0.1.0
```
