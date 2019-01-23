From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.5.2 -> 0.5.3
Date: Wed, 23 Jan 2019 12:30:50 +0000
Message-ID: <54497.c456784418@nixpkgs.nixlore.dev>
In-Reply-To: <54497@nixpkgs.nixlore.dev>
References: <54497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54497#issuecomment-456784418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I build this using `nix-review`. It seems that the hash doesn't match.

```
[asthma@dev:~/work/nixpkgs]$ nix-review pr 54497
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
pull/54497/head:refs/nix-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 7 (delta 5), reused 7 (delta 5), pack-reused 0
Unpacking objects: 100% (7/7), done.
From https://github.com/NixOS/nixpkgs
+ 3a99772d07a...be1b20ba93f refs/pull/54497/head -> refs/nix-review/1  (forced
update)
$ git worktree add /home/asthma/.cache/nix-review/pr-54497/nixpkgs
8ee43e01fad4dc7578a99e8db0a02a5d62054f82
Preparing worktree (detached HEAD 8ee43e01fad)
Checking out files: 100% (18063/18063), done.
HEAD is now at 8ee43e01fad linux: 4.9.151 -> 4.9.152
$ git merge --no-commit be1b20ba93f3dfa643bf09e3979d35f9fc0464ed
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox
true -f /home/asthma/.cache/nix-review/pr-54497/build.nix
fixed-output derivation produced path
'/nix/store/yqsgrbwqglb46bj3zmrryspqqvvqj36z-source' with sha256 hash
'009kjyb3r2p64wpdzfcmqr9swm5haaixbzvsbw1nd4wipwbp66y0' instead of the expected
hash '1jq41pd3nj534cricy1nq6wgk4wlwg239387n785aswpwd705jbb'
cannot build derivation
'/nix/store/9ir2xb05sw42a32xfqr4sk1hb2bibdrs-solc-0.5.3.drv': 1 dependencies
couldn't be built
cannot build derivation
'/nix/store/kpbi3ly02x63l4izxicwmn0a3ii34x6c-python3.7-slither-analyzer-0.3.0.drv':
1 dependencies couldn't be built
cannot build derivation '/nix/store/ssms918830ly7w2gs0sh2xdqqvia4y6i-env.drv':
2 dependencies couldn't be built
[0 built (1 failed), 22 copied (294.0 MiB), 45.9 MiB DL]
error: build of '/nix/store/ssms918830ly7w2gs0sh2xdqqvia4y6i-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/54497
2 package failed to build:
slither-analyzer solc

No packages were successfully build, skip nix-shell
$ git worktree prune

 [asthma@dev:~/work/nixpkgs]$
```
