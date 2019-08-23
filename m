From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupiter: add a kernel jsFile option
Date: Fri, 23 Aug 2019 15:35:06 +0000
Message-ID: <61177.c524361274@nixpkgs.nixlore.dev>
In-Reply-To: <61177@nixpkgs.nixlore.dev>
References: <61177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61177#issuecomment-524361274
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright.

Should be building fine now:

```bash
$ nix-shell -p nix-review --run "nix-review rev HEAD"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add /home/rgauthier/.cache/nix-review/rev-c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587/nixpkgs a4083fb4551ce6dda68ac684a2ca951d2fa3ab72
Preparing worktree (detached HEAD a4083fb4551)
HEAD is now at a4083fb4551 Merge pull request #67236 from Chiiruno/dev/general
$ nix-env -f /home/rgauthier/.cache/nix-review/rev-c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/rgauthier/.cache/nix-review/rev-c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/rgauthier/.cache/nix-review/rev-c4ad72bcb8e822bd7fe5aa978f6d35b3b9dae587/build.nix
[8 built, 676 copied (3620.9 MiB), 823.9 MiB DL]
3 package were build:
jupyter sage sageWithDoc
```
