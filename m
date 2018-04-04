From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: init at 0.1.0
Date: Wed, 04 Apr 2018 13:49:33 +0000
Message-ID: <38430.c378606349@nixpkgs.nixlore.dev>
In-Reply-To: <38430@nixpkgs.nixlore.dev>
References: <38430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38430#issuecomment-378606349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38430&attempt_id=77e82674-6506-4df6-a2d3-1fdecabc58d8)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge hash2 --no-commit
Building in /build/nox-review-2qh0gjh8: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 96 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/j1603wyfdag9j20prfw1yj8avzg23vy6-nix-review-0.1.0
```
