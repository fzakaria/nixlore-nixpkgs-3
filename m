From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node-packages-v10: add sass cli program
Date: Sat, 13 Jul 2019 10:25:28 +0000
Message-ID: <64566.c511110976@nixpkgs.nixlore.dev>
In-Reply-To: <64566@nixpkgs.nixlore.dev>
References: <64566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64566#issuecomment-511110976
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine and works for me, but I get the following building under ~nix-review~:

```
$ nix-review  pr 64566
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/64566/head:refs/nix-review/1
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 6 (delta 4), reused 6 (delta 4), pack-reused 0
Unpacking objects: 100% (6/6), done.
From https://github.com/NixOS/nixpkgs
   263b5244efd..23a51a61d8e  master     -> refs/nix-review/0
$ git worktree add /home/matt/.cache/nix-review/pr-64566-2/nixpkgs 23a51a61d8ea5c56d2f108bbb04ac7a2409ab58a
Preparing worktree (detached HEAD 23a51a61d8e)
HEAD is now at 23a51a61d8e vimPlugins: update (#64696)
$ git merge --no-commit 7178a4b14518b0fcee47ae2562595aa26dc4b8f9
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/matt/.cache/nix-review/pr-64566-2/build.nix
builder for '/nix/store/4a40gd2s35aczg7kkf16hmjz9sb6l27d-meguca-unstable-2019-03-12.drv' failed with exit code 2; last 10 log lines:
  github.com/bakape/meguca/templates
  github.com/bakape/meguca/db
  github.com/bakape/meguca/geoip
  github.com/bakape/meguca/cache
  github.com/bakape/meguca/parser
  github.com/bakape/meguca/imager
  github.com/bakape/meguca/websockets/feeds
  github.com/bakape/meguca/websockets
  github.com/bakape/meguca/server
  github.com/bakape/meguca
cannot build derivation '/nix/store/2wmq524fnvx7fy68sk0kpzrvgx1vclma-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/2wmq524fnvx7fy68sk0kpzrvgx1vclma-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64566
2 package are marked as broken and were skipped:
casperjs facette

1 package failed to build:
meguca

15 package were build:
azure-cli create-cycle-app fast-cli joplin lessc lumo npm2nix python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.oauthenticator shout sloc styx triton wasm-text-gen
```
