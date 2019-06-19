From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix electron crash when using file chooser dialog
Date: Wed, 19 Jun 2019 19:16:56 +0000
Message-ID: <55057.c503706461@nixpkgs.nixlore.dev>
In-Reply-To: <55057@nixpkgs.nixlore.dev>
References: <55057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55057#issuecomment-503706461
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

woah excellent tool!

```
$ nix-review pr https://github.com/NixOS/nixpkgs/pull/55057                                                                               
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/55057/head:refs/nix-review/1                                                              
remote: Enumerating objects: 942, done.
remote: Counting objects: 100% (942/942), done.
remote: Total 1468 (delta 942), reused 942 (delta 942), pack-reused 526
Receiving objects: 100% (1468/1468), 656.42 KiB | 2.12 MiB/s, done.
Resolving deltas: 100% (1081/1081), completed with 336 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master               -> refs/nix-review/0
 * [new ref]                 refs/pull/55057/head -> refs/nix-review/1
$ git worktree add /home/sarunas/.cache/nix-review/pr-55057/nixpkgs 7cb82ca2d369018bf488c06f15e8336b8d07c39f                                                                 
Preparing worktree (detached HEAD 7cb82ca2d36)
Checking out files: 100% (19123/19123), done.
HEAD is now at 7cb82ca2d36 Merge pull request #63490 from jonringer/bump_uproot
$ nix-env -f /home/sarunas/.cache/nix-review/pr-55057/nixpkgs -qaP --xml --out-path --show-trace                                                                             
$ git merge --no-commit 4fc1758c090331fab50311e2be6e9e83ab687381
Auto-merging pkgs/development/tools/electron/default.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/sarunas/.cache/nix-review/pr-55057/nixpkgs -qaP --xml --out-path --show-trace --meta                                                                      
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/sarunas/.cache/nix-review/pr-55057/build.nix                                        
[7 built, 73 copied (277.7 MiB), 117.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/55057
4 package were build:
electron nix-tour rambox-pro riot-desktop

[0.0 MiB DL]
$ nix-shell /home/sarunas/.cache/nix-review/pr-55057/shell.nix
these paths will be fetched (1.50 MiB download, 8.26 MiB unpacked):
  /nix/store/0dafhdnyj083nf0x9dvwk18m3lq6xl48-bash-interactive-4.4-p23-doc
  /nix/store/facixij6j1kq7g89z3kq4rcgnpr3kc68-bash-interactive-4.4-p23-man
  /nix/store/mhxrf6nbn2ylhj3i5h36kh0h27gsjdqx-bash-interactive-4.4-p23
  /nix/store/sw6pzval0dq3scy568acvzxkssljrz9b-readline-7.0p5
  /nix/store/sy0n5vqn2l16hb3w0yjxkixbfdmsvabk-bash-interactive-4.4-p23-dev
  /nix/store/w4qgvfgmkrszs3184inqjmvq6nwvr3wp-bash-interactive-4.4-p23-info
copying path '/nix/store/0dafhdnyj083nf0x9dvwk18m3lq6xl48-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/w4qgvfgmkrszs3184inqjmvq6nwvr3wp-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/facixij6j1kq7g89z3kq4rcgnpr3kc68-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/sw6pzval0dq3scy568acvzxkssljrz9b-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/mhxrf6nbn2ylhj3i5h36kh0h27gsjdqx-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/sy0n5vqn2l16hb3w0yjxkixbfdmsvabk-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
```
