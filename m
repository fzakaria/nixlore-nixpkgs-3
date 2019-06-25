From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kexec-tools arch purity problem
Date: Tue, 25 Jun 2019 22:38:55 +0000
Message-ID: <56290.c505648774@nixpkgs.nixlore.dev>
In-Reply-To: <56290@nixpkgs.nixlore.dev>
References: <56290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56290#issuecomment-505648774
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working on master. Not working on release-18.03
```
admin@ip-172-31-7-187:~/src/nixpkgs$ git branch
* master
  release-19.03
admin@ip-172-31-7-187:~/src/nixpkgs$ git rev-parse HEAD
880bc93fc0ad44ea5b973e532c338afeb70d2a71
admin@ip-172-31-7-187:~/src/nixpkgs$ nix --version
nix (Nix) 2.2.2
admin@ip-172-31-7-187:~/src/nixpkgs$ nix-build '<nixpkgs>' -A kexectools --argstr system armv7l-linux --verbose
....
gcc -fno-zero-initialized-in-bss -mcmodel=large -fno-PIC -fno-stack-protector -fno-asynchronous-unwind-tables -Wundef -Werror-implicit-function-declaration -Wdeclaration-after-statement -Werror=implicit-int -Werror=strict-prototypes -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -mcmodel=large -fno-PIC -fno-stack-protector -fno-asynchronous-unwind-tables -Wundef -Werror-implicit-function-declaration -Wdeclaration-after-statement -Werror=implicit-int -Werror=strict-prototypes -I./purgatory/include -I./purgatory/arch/arm64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/vcbhaawz3b3nqmj1cqhvfw3g9l0py13y-gcc-7.4.0/lib/gcc/armv7l-unknown-linux-gnueabihf/7.4.0/include  -c -MD -o purgatory/purgatory.o purgatory/purgatory.c
gcc: error: unrecognized command line option '-mcmodel=large'
gcc: error: unrecognized command line option '-mcmodel=large'
make: *** [Makefile:114: purgatory/purgatory.o] Error 1
builder for '/nix/store/fh80a2byl9hvvjf3x1qvvgm9k14m6imf-kexec-tools-2.0.19.drv' failed with exit code 2
error: build of '/nix/store/fh80a2byl9hvvjf3x1qvvgm9k14m6imf-kexec-tools-2.0.19.drv' failed
```
