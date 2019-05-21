From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colm: 0.13.0.6 -> 0.13.0.7
Date: Tue, 21 May 2019 14:10:51 +0000
Message-ID: <61799.r240072279@nixpkgs.nixlore.dev>
In-Reply-To: <61799@nixpkgs.nixlore.dev>
References: <61799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61799#pullrequestreview-240072279
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ragelDev fails to build

```
$ nix build --no-link --keep-going --max-jobs 1 --option build-use-sandbox true -f /root/.cache/nix-review/pr-61799/build.nix
builder for '/nix/store/8sl1mrygq6dr0vr3skwpn8mi913vhzah-ragel-7.0.0.11.drv' failed with exit code 1; last 10 log lines:
  checking dynamic linker characteristics... (cached) GNU/Linux ld.so
  checking how to hardcode library paths into programs... immediate
  checking whether make sets $(MAKE)... (cached) yes
  checking size of int... 4
  checking size of long... 8
  checking for ragel... no
  checking for kelbt... no
  checking for /nix/store/z4h2b6i67jw5p3jkb6va40z7ixxcy60l-colm-0.13.0.7/bin/colm... yes
  checking for /nix/store/z4h2b6i67jw5p3jkb6va40z7ixxcy60l-colm-0.13.0.7/bin/colm... (cached) yes
  configure: error: check colm: expected version 0.13.0.6, but 0.13.0.7 is installed 
[1/3/6 built (1 failed), 18 copied (227.5/227.6 MiB), 25.2 MiB DL] building hyperscan-5.1.1 (buildPhase): [ 19%] Building C object CMakeFiles/hs_exec_shared_avx512.dir/src/nfa/truffle.c.o
cannot build derivation '/nix/store/7fm3pplv1qifmbx764xlfcn0bndnsl3n-env.drv': 1 dependencies couldn't be built
[5 built (1 failed), 18 copied (227.5 MiB), 25.2 MiB DL]
error: build of '/nix/store/7fm3pplv1qifmbx764xlfcn0bndnsl3n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/61799
1 package failed to build:
ragelDev
```

however, the package itself looks to be working

```
[nix-shell:~/.cache/nix-review/pr-61799/results]# ./colm/bin/colm hello_world.lm

[nix-shell:~/.cache/nix-review/pr-61799/results]# ./hello_world 
hello world

[nix-shell:~/.cache/nix-review/pr-61799/results]# 
```
