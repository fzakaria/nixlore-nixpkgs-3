From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum.ltc: 3.1.3.1 -> 3.3.8.1
Date: Mon, 16 Sep 2019 15:08:29 +0000
Message-ID: <68514.c531820547@nixpkgs.nixlore.dev>
In-Reply-To: <68514@nixpkgs.nixlore.dev>
References: <68514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68514#issuecomment-531820547
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me:

```
❯ nix-review pr 68514
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/68514/head:refs/nix-review/1
remote: Enumerating objects: 1499, done.
remote: Counting objects: 100% (1499/1499), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 3132 (delta 1496), reused 1496 (delta 1496), pack-reused 1633
Receiving objects: 100% (3132/3132), 2.43 MiB | 2.45 MiB/s, done.
Resolving deltas: 100% (2240/2240), completed with 639 local objects.
From https://github.com/NixOS/nixpkgs
   79ec84fb96f..046ea6d08fc  master     -> refs/nix-review/0
$ git worktree add /home/asymmetric/.cache/nix-review/pr-68514-1/nixpkgs 046ea6d08fce7bdc6360905adafae793310edfc2
Preparing worktree (detached HEAD 046ea6d08fc)
Checking out files: 100% (19831/19831), done.
HEAD is now at 046ea6d08fc ccacheWrapper: make usable with clang
$ git merge --no-commit 4c38d83e63c9632e8f5a73c8672146d9efee8991
Already up to date.
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/asymmetric/.cache/nix-review/pr-68514-1/build.nix
[6 built, 12 copied (255.8 MiB), 35.9 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68514
1 package were build:
electrum-ltc

$ nix-shell /home/asymmetric/.cache/nix-review/pr-68514-1/shell.nix
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/w4bin8lakab76zmcvixql3x77w7329zs-bash-interactive-4.4-p23-dev
copying path '/nix/store/w4bin8lakab76zmcvixql3x77w7329zs-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nix-review/pr-68514-1]$ results/electrum-ltc/bin/electrum-ltc
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
