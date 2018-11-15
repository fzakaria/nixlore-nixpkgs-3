From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.6.0 -> 0.6.1
Date: Thu, 15 Nov 2018 13:02:06 +0000
Message-ID: <50397.c439032530@nixpkgs.nixlore.dev>
In-Reply-To: <50397@nixpkgs.nixlore.dev>
References: <50397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50397#issuecomment-439032530
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50397&attempt_id=02f29ad0-f513-4bf4-aea8-d72732566892)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add ./.review/rev-hash1 hash1
$ git merge --no-commit hash1
Building in /build/nix-review-1442eg6a
$ nix-shell --no-out-link --keep-going --max-jobs 2 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/vsvl7wm40pp1wwk8qvfvasr7g9kw0sxr-nix-review-0.6.1
```
