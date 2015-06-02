From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git shows bizarre error with a particular repo
Date: Tue, 02 Jun 2015 19:11:29 +0000
Message-ID: <8136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8136
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 /tmp  git clone git://github.com/ssfrr/AudioIO.jl.git
Cloning into 'AudioIO.jl'...
remote: Counting objects: 805, done.
remote: Total 805 (delta 0), reused 0 (delta 0), pack-reused 805
Receiving objects: 100% (805/805), 491.72 KiB | 355.00 KiB/s, done.
Resolving deltas: 100% (453/453), done.
Checking connectivity... done.
 /tmp  cd AudioIO.jl 
 AudioIO.jl git:(master) git reset --hard 99ac59c936dd873481f28ee440e45b3477bd4aea
HEAD is now at 99ac59c temporarily removes Pacman support until BinDeps is released with it
 AudioIO.jl git:(master) 
```

works fine, but:

```
 /tmp  nix-prefetch-git git://github.com/ssfrr/AudioIO.jl.git 99ac59c936dd873481f28ee440e45b3477bd4aea
Initialized empty Git repository in /tmp/git-checkout-tmp-I5jisAMN/git-export/.git/
fatal: Invalid refspec '+refs/tags/v0.1.1^{}'
remote: Counting objects: 799, done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 799 (delta 0), reused 4 (delta 0), pack-reused 795
Receiving objects: 100% (799/799), 491.18 KiB | 383.00 KiB/s, done.
Resolving deltas: 100% (450/450), done.
From git://github.com/ssfrr/AudioIO.jl
 * [new branch]      alloc_reduce -> origin/alloc_reduce
 * [new branch]      audionode_task -> origin/audionode_task
 * [new branch]      cpu_usage  -> origin/cpu_usage
 * [new branch]      dev_select -> origin/dev_select
 * [new branch]      master     -> origin/master
 * [new branch]      master_mixer -> origin/master_mixer
 * [new branch]      noblock    -> origin/noblock
 * [new branch]      render_tasks -> origin/render_tasks
 * [new branch]      signal     -> origin/signal
 * [new branch]      signals    -> origin/signals
 * [new branch]      stereo     -> origin/stereo
 * [new branch]      type_refactor -> origin/type_refactor
 * [new tag]         v0.0.1     -> v0.0.1
 * [new tag]         v0.0.2     -> v0.0.2
 * [new tag]         v0.0.4     -> v0.0.4
 * [new tag]         v0.1.0     -> v0.1.0
fatal: reference is not a tree: 99ac59c936dd873481f28ee440e45b3477bd4aea
Unable to checkout 99ac59c936dd873481f28ee440e45b3477bd4aea from git://github.com/ssfrr/AudioIO.jl.git.
 /tmp  
```

doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8136
