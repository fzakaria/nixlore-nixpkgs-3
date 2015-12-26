From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Avoid depending on gcc for the darwin build
Date: Sat, 26 Dec 2015 00:24:22 +0000
Message-ID: <11949.c167268327@nixpkgs.nixlore.dev>
In-Reply-To: <11949@nixpkgs.nixlore.dev>
References: <11949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11949#issuecomment-167268327
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a run after rebasing on top of the latest nixpkgs, on darwin `dmd` calls `clang` now like this:

```
$ ~/wo/nixpkgs/result/bin/dmd hello.d -v
[...]
clang hello.o -o hello -m64 -L/nix/store/dhp84sj2avr5jr5l83amc9n0k9h24rwx-dmd-2.067.1/lib -lphobos2 -lpthread -lm
```

Appending `-v` shows the call to `ld`. 

```
$ clang hello.o -o hello -m64 -L/nix/store/dhp84sj2avr5jr5l83amc9n0k9h24rwx-dmd-2.067.1/lib -lphobos2 -lpthread -lm -v
clang version 3.7.0 (tags/RELEASE_370/final)
Target: x86_64-apple-darwin14.3.0
Thread model: posix
 "/nix/store/yv3p6inkwbjpdj4czhd1x7hn2r99xfd3-clang-wrapper-3.7.0/bin/ld" -demangle -dynamic -arch x86_64 -macosx_version_min 10.10.0 -o hello -L/nix/store/dhp84sj2avr5jr5l83amc9n0k9h24rwx-dmd-2.067.1/lib -L/nix/store/fhdy8jsrrc28qahvaz00cpd6vllczyri-Libsystem-1197.1.1/lib hello.o -lphobos2 -lpthread -lm -lSystem
```
