From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby build segfaults when nix-daemon runs inside a `ulimit -s 300000`
Date: Thu, 14 Jun 2018 10:51:03 +0000
Message-ID: <41997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41997
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm building ruby on a CentOS machine with a custom nix prefix. (The installation is with a regular user, without root privileges running the nix-daemon in a mutually trusted multi-user setup.)
When I tried building ruby (for nixpkgs at 211309626af028dba079f7b8c08c5bf63a7a2969), I get a segfault:
```
    linking miniruby
    generating encdb.h
    make: *** [uncommon.mk:625: .rbconfig.time] Segmentation fault (core
    dumped)
    make: *** Waiting for unfinished jobs....
    make: *** [uncommon.mk:818: encdb.h] Segmentation fault (core dumped)
```
The segfault occurs in `reserve_stack` (thread_pthread.c:722)
This seems to be a long standing issue for ruby, since there are lots of threads discussing this online.
Most of the suggestions revolve around configuring with `--with-setjmp-type=_setjmp` or compiling with `-O0`, `-fno-omit-frame-pointer`, `-fno-stack-protector`. Sadly none of those suggestions worked.

I did however manage to build ruby when running the `nix-daemon` inside a shell where I set the stacksize to unlimited using `ulimit -s unlimited`. My CentOS machine seems to have a default value of `ulimit -s 300000`. This default leads to a crash of miniruby during the build.
This seems like an impurity in the build process.

My nix setup might be a really weird edge-case, but I was wondering if we should still set `uname -s unlimited` in the `preBuild` phase in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41997
