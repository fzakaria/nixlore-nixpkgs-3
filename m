From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum.ltc: 3.1.3.1 -> 3.3.8.1
Date: Mon, 16 Sep 2019 15:10:44 +0000
Message-ID: <68555.c531821559@nixpkgs.nixlore.dev>
In-Reply-To: <68555@nixpkgs.nixlore.dev>
References: <68555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68555#issuecomment-531821559
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't run this:

```
❯ nix-review pr 68555
$ git fetch --force https://github.com/NixOS/nixpkgs release-19.09:refs/nix-review/0 pull/68555/head:refs/nix-review/1
remote: Enumerating objects: 576, done.
remote: Counting objects: 100% (576/576), done.
remote: Total 1054 (delta 575), reused 576 (delta 575), pack-reused 478
Receiving objects: 100% (1054/1054), 939.73 KiB | 1.69 MiB/s, done.
Resolving deltas: 100% (818/818), completed with 113 local objects.
From https://github.com/NixOS/nixpkgs
 + 046ea6d08fc...4976c82fb00 release-19.09        -> refs/nix-review/0  (forced update)
 + 4c38d83e63c...22cb5196ca2 refs/pull/68555/head -> refs/nix-review/1  (forced update)
 * [new tag]                 19.09-beta           -> 19.09-beta
$ git worktree add /home/asymmetric/.cache/nix-review/pr-68555/nixpkgs 4976c82fb0022d96c65a3c429e4218f92c11cc87
Preparing worktree (detached HEAD 4976c82fb00)
Checking out files: 100% (19792/19792), done.
HEAD is now at 4976c82fb00 ccacheWrapper: make usable with clang
$ git merge --no-commit 22cb5196ca20f723fe810cc0f909cc5269a3aa5b
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/asymmetric/.cache/nix-review/pr-68555/build.nix
[2 built, 133 copied (472.8 MiB), 78.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68555
1 package were build:
electrum-ltc

$ nix-shell /home/asymmetric/.cache/nix-review/pr-68555/shell.nix

[nix-shell:~/.cache/nix-review/pr-68555]$ results/electrum-ltc/bin/electrum-ltc
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted
```
