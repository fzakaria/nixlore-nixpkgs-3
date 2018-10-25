From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.5.2 -> 0.5.3
Date: Thu, 25 Oct 2018 16:13:40 +0000
Message-ID: <49113.c433113245@nixpkgs.nixlore.dev>
In-Reply-To: <49113@nixpkgs.nixlore.dev>
References: <49113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49113#issuecomment-433113245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49113&attempt_id=49049a00-3271-4a2a-a84c-419fd6896f0f)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /build/nox-review-j9e5mr75
$ nix-shell --no-out-link --keep-going --max-jobs 64 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/1
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/jf2xqb4maw2nqlds13xw2pkgx91f80is-nix-review-0.5.3
```
