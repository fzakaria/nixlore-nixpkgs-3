From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.6.0 -> 0.6.1
Date: Thu, 15 Nov 2018 12:54:15 +0000
Message-ID: <50397.c439030408@nixpkgs.nixlore.dev>
In-Reply-To: <50397@nixpkgs.nixlore.dev>
References: <50397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50397#issuecomment-439030408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50397&attempt_id=aeab23f5-2f95-4d12-9d29-bbe3c232543f)

Attempted: nix-review

Partial log (click to expand)
```
$ nix-shell -p pong3d
$ git worktree prune
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add ./.review/rev-hash1 hash1
$ git merge --no-commit hash1
Building in /build/nix-review-8ulcrusc
$ nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true --builders ssh://joerg@10.243.29.170 aarch64-linux -p pong3d
$ nix-shell -p pong3d
$ git worktree prune
/nix/store/vsvl7wm40pp1wwk8qvfvasr7g9kw0sxr-nix-review-0.6.1
```
