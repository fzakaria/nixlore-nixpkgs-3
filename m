From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: refactor LUA_PATH env var and don't expose it at runtime
Date: Sat, 27 Apr 2019 16:00:25 +0000
Message-ID: <60329.c487297731@nixpkgs.nixlore.dev>
In-Reply-To: <60329@nixpkgs.nixlore.dev>
References: <60329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60329#issuecomment-487297731
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-shell -p nix-review --run "nix-review pr 60329"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/60329/head:refs/nix-review/1
From https://github.com/NixOS/nixpkgs
 * [new ref]             refs/pull/60329/head -> refs/nix-review/1
$ git worktree add /home/stefano/.cache/nix-review/pr-60329/nixpkgs 028119189dbebef0563afa73352ac96e75232c3b
Preparing worktree (detached HEAD 028119189)
Checking out files: 100% (18946/18946), done.
HEAD is now at 028119189 vimPlugins: update (#60325)
$ nix-env -f /home/stefano/.cache/nix-review/pr-60329/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit c973e15fb6f54f5d1bc783dddfeddd59ba664226
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/stefano/.cache/nix-review/pr-60329/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/stefano/.cache/nix-review/pr-60329/build.nix
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/60329
1 package were build:
awesome

[0.0 MiB DL]
$ nix-shell /home/stefano/.cache/nix-review/pr-60329/shell.nix
these paths will be fetched (1.50 MiB download, 8.26 MiB unpacked):
  /nix/store/1gw1mzd1dgxv9jl9292cy89agkn6igcw-bash-interactive-4.4-p23-dev
  /nix/store/379yd8pmrr4c6i6gsacyds8k46n0p047-bash-interactive-4.4-p23-info
  /nix/store/bv1fz2naz0byqy8j6d8bfjxiybq36d20-bash-interactive-4.4-p23-doc
  /nix/store/ds68m7w92kxc16x5xskndx8g53jc0iqs-readline-7.0p5
  /nix/store/jx8g6cjv2y5rs69ym08b0pj3ngxvnhhg-bash-interactive-4.4-p23
  /nix/store/ybq0y45n1ksgv5wiqmb9823jjbwa8a9y-bash-interactive-4.4-p23-man
copying path '/nix/store/bv1fz2naz0byqy8j6d8bfjxiybq36d20-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/379yd8pmrr4c6i6gsacyds8k46n0p047-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ybq0y45n1ksgv5wiqmb9823jjbwa8a9y-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/ds68m7w92kxc16x5xskndx8g53jc0iqs-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/jx8g6cjv2y5rs69ym08b0pj3ngxvnhhg-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/1gw1mzd1dgxv9jl9292cy89agkn6igcw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nix-review/pr-60329]$
```
