From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.50.2 -> 1.51.0
Date: Wed, 04 Mar 2020 10:00:04 +0000
Message-ID: <81678.c594428634@nixpkgs.nixlore.dev>
In-Reply-To: <81678@nixpkgs.nixlore.dev>
References: <81678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81678#issuecomment-594428634
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[cole@xeep:~/code/nixpkgs-rclone]$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 24, done.
remote: Counting objects: 100% (24/24), done.
remote: Compressing objects: 100% (10/10), done.
remote: Total 26 (delta 15), reused 15 (delta 13), pack-reused 2
Unpacking objects: 100% (26/26), 45.80 KiB | 976.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   29150a28c08..7aa084521b3  master     -> refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-58ea5f3a177b0eb50497f60be136c94c1d70c2c3/nixpkgs 7aa084521b34efd71e9b17728f605011a1565a36
Preparing worktree (detached HEAD 7aa084521b3)
Updating files: 100% (21112/21112), done.
HEAD is now at 7aa084521b3 Merge pull request #81694 from r-ryantm/auto-update/liblouis
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-58ea5f3a177b0eb50497f60be136c94c1d70c2c3/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 58ea5f3a177b0eb50497f60be136c94c1d70c2c3
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-58ea5f3a177b0eb50497f60be136c94c1d70c2c3/nixpkgs -qaP --xml --out-path --show-trace --meta
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'override'
derivation 'gnome-tour-0.0.1' has invalid meta attribute 'overrideDerivation'
2 package updated:
git-annex-remote-rclone rclone (1.50.2 → 1.51.0)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-58ea5f3a177b0eb50497f60be136c94c1d70c2c3/build.nix
[5 built, 23 copied (535.9 MiB), 135.2 MiB DL]
2 package built:
gitAndTools.git-annex-remote-rclone rclone

$ nix-shell /home/cole/.cache/nixpkgs-review/rev-58ea5f3a177b0eb50497f60be136c94c1d70c2c3/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/6wf86wppdpy6hwlv9c7dickvs547n2bv-bash-interactive-4.4-p23-dev
  /nix/store/apah3qkxv6s05rj3rvlliw7gjdfwmi1a-bash-interactive-4.4-p23-doc
  /nix/store/cqdbhg2xv6mql8j80ybk05cz3m9fgi4b-bash-interactive-4.4-p23-man
  /nix/store/f5lqh5am3a6cbxq25yan13cqv32qcmf1-bash-interactive-4.4-p23
  /nix/store/g4n1li9q6cg70mg81xlrhb1z4rcrs7ba-bash-interactive-4.4-p23-info
  /nix/store/xf23gh81m2x0pb2cld494rfdll4afb2w-readline-7.0p5
copying path '/nix/store/apah3qkxv6s05rj3rvlliw7gjdfwmi1a-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/g4n1li9q6cg70mg81xlrhb1z4rcrs7ba-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/cqdbhg2xv6mql8j80ybk05cz3m9fgi4b-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/xf23gh81m2x0pb2cld494rfdll4afb2w-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/f5lqh5am3a6cbxq25yan13cqv32qcmf1-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/6wf86wppdpy6hwlv9c7dickvs547n2bv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...


```
