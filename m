From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: init at 0.1.0
Date: Wed, 04 Apr 2018 13:48:45 +0000
Message-ID: <38430.c378606062@nixpkgs.nixlore.dev>
In-Reply-To: <38430@nixpkgs.nixlore.dev>
References: <38430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38430#issuecomment-378606062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38430&attempt_id=7dcb62b6-5420-44e3-9106-76bbabcf22a3)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/1/head:refs/nix-review/1
$ git worktree add ./.review/pr-1 hash1
$ git merge hash2 --no-commit
Building in /private/tmp/nix-build-nix-review-0.1.0.drv-0/nox-review-qxoz0les: pong3d
$ nix-shell --no-out-link --keep-going --max-jobs 8 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/rdwjr8z71ampddm91y5snyb2q2bi43xv-nix-review-0.1.0
```
