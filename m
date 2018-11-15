From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.6.0 -> 0.6.1
Date: Thu, 15 Nov 2018 12:53:51 +0000
Message-ID: <50397.c439030298@nixpkgs.nixlore.dev>
In-Reply-To: <50397@nixpkgs.nixlore.dev>
References: <50397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50397#issuecomment-439030298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50397&attempt_id=e592959e-6a93-49f7-b175-e84da5ae4d06)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add ./.review/rev-hash1 hash1
$ git merge --no-commit hash1
Building in /private/tmp/nix-build-nix-review-0.6.1.drv-0/nix-review-ojnhbw4n
$ nix-shell --no-out-link --keep-going --max-jobs 8 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/nylnjr29skm5zd98j8pwldj5gyfwjm95-nix-review-0.6.1
```
