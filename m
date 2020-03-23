From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: 2.4.1 -> 2.4.2
Date: Mon, 23 Mar 2020 09:22:36 +0000
Message-ID: <83128.c602477099@nixpkgs.nixlore.dev>
In-Reply-To: <83128@nixpkgs.nixlore.dev>
References: <83128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83128#issuecomment-602477099
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A dependent package (tambura) fails to build both with this change and in the master:

Failing package review:
```
nixpkgs-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/miminar/.cache/nixpkgs-review/rev-bb317ecbc684fddc12cc78d607272826ed29a9c7/nixpkgs 6c48c7b81f230e469becfe7f8447c434a955f08b
Preparing worktree (detached HEAD 6c48c7b81f2)
Updating files: 100% (21248/21248), done.
HEAD is now at 6c48c7b81f2 fd: 7.4.0 -> 7.5.0
$ nix-env -f /home/miminar/.cache/nixpkgs-review/rev-bb317ecbc684fddc12cc78d607272826ed29a9c7/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit bb317ecbc684fddc12cc78d607272826ed29a9c7
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/miminar/.cache/nixpkgs-review/rev-bb317ecbc684fddc12cc78d607272826ed29a9c7/nixpkgs -qaP --xml --out-path --show-trace --meta
19 package updated:
aj-snapshot carla faust2jack faust2jaqt ffado (2.4.1 → 2.4.2) ffado (2.4.1 → 2.4.2) giada jack1 jack2 jackmix lsp-plugins ltc-tools luppp pulseeffects shotcut soundtracker Tambura tetraproc tuxguitar                                                                                                                                                                                     

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/miminar/.cache/nixpkgs-review/rev-bb317ecbc684fddc12cc78d607272826ed29a9c7/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
waiting for locks or build slots...
builder for '/nix/store/505csnqn7ic0z93hxbpvy9fh9w4yblmy-Tambura-1.0.drv' failed with exit code 1; last 10 log lines:
  building
  sh: which: not found
  sh: which: not found
  sh: which: not found
  /nix/store/4364p9986svv5fzski7dj1yfy3v07xni-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
  /nix/store/4364p9986svv5fzski7dj1yfy3v07xni-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
  sh: which: not found
   
  start parser
  ERROR : unable to open file oscillator.lib
cannot build derivation '/nix/store/ys7871z1z0h6i5bcfgnx63v34zqrihh9-env.drv': 1 dependencies couldn't be built
[4 built (1 failed)]
error: build of '/nix/store/ys7871z1z0h6i5bcfgnx63v34zqrihh9-env.drv' failed
1 package failed to build:
tambura

17 package built:
aj-snapshot carla faust2jack faust2jaqt ffado giada jack1 jack2 jackmix_jack1 lsp-plugins ltc-tools luppp pulseeffects shotcut soundtracker tetraproc tuxguitar
```
Failing build in master:
```
nix-build $(pwd) -A tambura 
these derivations will be built:
  /nix/store/w4zc1a582ja8dmfqs94nvzglcpk7j4d5-Tambura-1.0.drv
these paths will be fetched (1.39 MiB download, 8.42 MiB unpacked):
  /nix/store/1s1gvnww2rzpzz3wds79nvgdpmd8xkc5-ffado-2.4.1
  /nix/store/91wxhs4rp6dacz76ya7rrkdh3rg8anjj-jack2-1.9.14
  /nix/store/dja1nhnr23f4r4324ifxs52dzx50lacr-faust2jaqt-2.20.2
copying path '/nix/store/1s1gvnww2rzpzz3wds79nvgdpmd8xkc5-ffado-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/91wxhs4rp6dacz76ya7rrkdh3rg8anjj-jack2-1.9.14' from 'https://cache.nixos.org'...
copying path '/nix/store/dja1nhnr23f4r4324ifxs52dzx50lacr-faust2jaqt-2.20.2' from 'https://cache.nixos.org'...
building '/nix/store/w4zc1a582ja8dmfqs94nvzglcpk7j4d5-Tambura-1.0.drv'...
unpacking sources
unpacking source archive /nix/store/a58fp3a7f3dpxiyhv1gcw2r1jp1lrk6f-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
sh: which: not found
sh: which: not found
sh: which: not found
/nix/store/dja1nhnr23f4r4324ifxs52dzx50lacr-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
/nix/store/dja1nhnr23f4r4324ifxs52dzx50lacr-faust2jaqt-2.20.2/bin/.faust2jaqt-wrapped: line 29: which: command not found
sh: which: not found

start parser
ERROR : unable to open file oscillator.lib
builder for '/nix/store/w4zc1a582ja8dmfqs94nvzglcpk7j4d5-Tambura-1.0.drv' failed with exit code 1
error: build of '/nix/store/w4zc1a582ja8dmfqs94nvzglcpk7j4d5-Tambura-1.0.drv' failed
```
That can be addressed in a follow-up I guess.

**cc** @magnetophon
