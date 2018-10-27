From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.5.3 -> 0.6.0
Date: Sat, 27 Oct 2018 17:24:31 +0000
Message-ID: <49289.c433639312@nixpkgs.nixlore.dev>
In-Reply-To: <49289@nixpkgs.nixlore.dev>
References: <49289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49289#issuecomment-433639312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49289&attempt_id=06c2355f-f05d-4419-989b-ac1f015c043e)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /build/nix-review-r7yfh8jo
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/1
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/b25ysn6ndaplys7dydilhlppz6phh0wh-nix-review-0.6.0
```
