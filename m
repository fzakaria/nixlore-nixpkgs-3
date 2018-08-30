From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.5.0 -> 0.5.2
Date: Thu, 30 Aug 2018 06:27:42 +0000
Message-ID: <45770.c417204339@nixpkgs.nixlore.dev>
In-Reply-To: <45770@nixpkgs.nixlore.dev>
References: <45770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45770#issuecomment-417204339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45770&attempt_id=0c349599-bf65-45ee-9ad5-f8d1a8dea296)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /build/nox-review-djctwhjo: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/1
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/pqb0j1lrvm19pbfsb4fxl6zgs9a0hi7y-nix-review-0.5.1
```
