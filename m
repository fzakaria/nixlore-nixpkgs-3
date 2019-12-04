From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: 3.1.1 -> 3.1.2
Date: Wed, 04 Dec 2019 18:14:54 +0000
Message-ID: <74906.c561772676@nixpkgs.nixlore.dev>
In-Reply-To: <74906@nixpkgs.nixlore.dev>
References: <74906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74906#issuecomment-561772676
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me. Can you check the hash?

```
[davidak@ethmoid:~/code/nixpkgs]$ nix-shell -p nix-review --run "nix-review pr 74906"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/74906/head:refs/nix-review/1
remote: Enumerating objects: 378, done.
remote: Counting objects: 100% (378/378), done.
remote: Compressing objects: 100% (23/23), done.
remote: Total 563 (delta 367), reused 356 (delta 355), pack-reused 185
Receiving objects: 100% (563/563), 504.74 KiB | 1.22 MiB/s, done.
Resolving deltas: 100% (414/414), completed with 188 local objects.
From https://github.com/NixOS/nixpkgs
 + 84586a4514d...bcfa14af154 master               -> refs/nix-review/0  (forced update)
 + 240f189d03a...091226bef0a refs/pull/74906/head -> refs/nix-review/1  (forced update)
$ git worktree add /home/davidak/.cache/nix-review/pr-74906/nixpkgs bcfa14af1544367bbb2245fc639b470124514385
Preparing worktree (detached HEAD bcfa14af154)
Updating files: 100% (20404/20404), done.
HEAD is now at bcfa14af154 terraform-providers: bump version (#74991)
$ git merge --no-commit 091226bef0ab31a102496350f7a642fedea67379
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/davidak/.cache/nix-review/pr-74906/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
hash mismatch in fixed-output derivation '/nix/store/qz0yias0gb0gchbcfb3fppckyr7psa21-source':
  wanted: sha256:0wnjvxn3pim1fp31f70m2fmxr0v7zqlg3vcv8dfmvphpm73wqv28
  got:    sha256:12305wj2i4067jc50l8r0wmb7zjcna24fli8vb8kiaild0jrlip6
cannot build derivation '/nix/store/q0mfn2zi6xc35yasa93kmmn9sz5wncym-godot-3.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vvag0ii2cqk4n46675cclsz8lbnmszn2-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 7 copied (10.0 MiB), 1.8 MiB DL]
error: build of '/nix/store/vvag0ii2cqk4n46675cclsz8lbnmszn2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74906
1 package failed to build:
godot
```
