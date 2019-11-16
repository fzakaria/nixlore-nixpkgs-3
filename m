From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak-client: fix stuck build
Date: Sat, 16 Nov 2019 07:29:59 +0000
Message-ID: <73485.c554613119@nixpkgs.nixlore.dev>
In-Reply-To: <73485@nixpkgs.nixlore.dev>
References: <73485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73485#issuecomment-554613119
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good over here!
```
❯ nix-shell -p nix-review --run 'nix-review pr 73485'
these paths will be fetched (0.03 MiB download, 0.10 MiB unpacked):
  /nix/store/m248jqzwk93vbx16p9ap353bj3p5d567-nix-review-2.0.1
copying path '/nix/store/m248jqzwk93vbx16p9ap353bj3p5d567-nix-review-2.0.1' from 'https://cache.nixos.org'...
$ git fetch --force https://github.com/NixOS/nixpkgs release-19.09:refs/nix-review/0 pull/73485/head:refs/nix-review/1
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Total 6 (delta 5), reused 6 (delta 5), pack-reused 0
Unpacking objects: 100% (6/6), done.
From https://github.com/NixOS/nixpkgs
 + abdc1eaed21...9104be2ee08 release-19.09        -> refs/nix-review/0  (forced update)
 + c66835b42ae...3efadb07287 refs/pull/73485/head -> refs/nix-review/1  (forced update)
$ git worktree add /home/bemeurer/.cache/nix-review/pr-73485/nixpkgs 9104be2ee08f2fea20e0809ac667a99f2c37582b
Preparing worktree (detached HEAD 9104be2ee08)
Updating files: 100% (19843/19843), done.
HEAD is now at 9104be2ee08 nextcloud: 16.0.5 -> 16.0.6
$ nix-env -f /home/bemeurer/.cache/nix-review/pr-73485/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 3efadb072876b1a55f9ce98c2e13d78d2e769626
Updating 9104be2ee08..3efadb07287
Fast-forward
 pkgs/applications/networking/instant-messengers/teamspeak/client.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)
$ nix-env -f /home/bemeurer/.cache/nix-review/pr-73485/nixpkgs -qaP --xml --out-path --show-trace --meta
$ nix build --no-link --keep-going --max-jobs 12 --option build-use-sandbox true -f /home/bemeurer/.cache/nix-review/pr-73485/build.nix
[6 built, 192 copied (888.1 MiB), 189.5 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73485
1 package were build:
teamspeak_client

[0.0 MiB DL]
$ nix-shell /home/bemeurer/.cache/nix-review/pr-73485/shell.nix
```
