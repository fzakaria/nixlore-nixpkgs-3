From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Wed, 23 Jan 2019 08:35:14 +0000
Message-ID: <54485.c456714754@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-456714754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running `nix-review` to test out the changes. Perhaps its my local environment but here's the output.

```
[asthma@dev:~/work/nixpkgs]$ nix-review pr 54485
$ git fetch --force https://github.com/NixOS/nixpkgs staging:refs/nix-review/0
pull/54485/head:refs/nix-review/1
remote: Enumerating objects: 94, done.
remote: Counting objects: 100% (94/94), done.
remote: Total 110 (delta 94), reused 94 (delta 94), pack-reused 16
Receiving objects: 100% (110/110), 30.15 KiB | 15.08 MiB/s, done.
Resolving deltas: 100% (94/94), completed with 76 local objects.
From https://github.com/NixOS/nixpkgs
+ c64951515b3...9b055427f5d staging              -> refs/nix-review/0  (forced
update)
+ 8844f09d53a...d966f31f23b refs/pull/54485/head -> refs/nix-review/1
(forced update)
$ git worktree add /home/asthma/.cache/nix-review/pr-54485/nixpkgs
9b055427f5d6070a9cd3d2c7aa65c4989b0a78d7
Preparing worktree (detached HEAD 9b055427f5d)
Checking out files: 100% (18064/18064), done.
HEAD is now at 9b055427f5d alsaLib: 1.1.7 -> 1.1.8
$ git merge --no-commit d966f31f23b5cb37c0e6bd8553f8503c0465f205
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox
true -f /home/asthma/.cache/nix-review/pr-54485/build.nix
error: syntax error, unexpected IF, expecting ID or OR_KW or DOLLAR_CURLY or
'"', at /home/asthma/.cache/nix-review/pr-54485/build.nix:5852:21
https://github.com/NixOS/nixpkgs/pull/54485
550 package are marked as broken and were skipped:

-- a list of the broken packages --

2 package were blacklisted:
tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test

23609 package failed to build:
-- a huge list of packages --
```
