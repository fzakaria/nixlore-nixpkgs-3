From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.3.0 -> 0.4.0
Date: Tue, 07 Aug 2018 00:33:12 +0000
Message-ID: <44584.c410894922@nixpkgs.nixlore.dev>
In-Reply-To: <44584@nixpkgs.nixlore.dev>
References: <44584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44584#issuecomment-410894922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44584&attempt_id=91a518b0-d0a5-422f-a4d3-b734e31d1317)

Attempted: nix-review

Partial log (click to expand)
```
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge --no-commit hash2
Building in /private/tmp/nix-build-nix-review-0.4.0.drv-0/nox-review-tpndocl7: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 8 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
https://github.com/NixOS/nixpkgs/pull/1
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/4j7zm6v05w0apa8blfxvn77gaf48krv9-nix-review-0.4.0
```
