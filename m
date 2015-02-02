From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixing and updating shake, the haskell make-alike.
Date: Mon, 02 Feb 2015 14:31:27 +0000
Message-ID: <5843.c72466144@nixpkgs.nixlore.dev>
In-Reply-To: <5843@nixpkgs.nixlore.dev>
References: <5843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5843#issuecomment-72466144
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That probably just means it should be patched to just ask for cc, like most
things. Mac OS 10.10 stopped shipping with a program called gcc.

On Mon, Feb 2, 2015 at 9:29 AM, Kris Jenkins notifications@github.com
wrote:

> I didn't recall, so I've just re-run it without gcc. The test suite throws
> this error (on OSX at least):
> 
> Writing report to $OUT/self/report.html
> Build completed in 0:26m
> 
> ## BUILD self --no-build --report=-
> 
> Writing report to output/self/report.html
> Writing report to -
> - This database has tracked 1 runs.
> - There are 434 rules (434 rebuilt in the last run).
> - Building required 53 traced commands (53 in the last run).
> - The total (unparallelised) time is 52.39s of which 51.97s is traced commands.
> - The longest rule takes 3.12s (output/self/Development/Shake/Progress.o output/self/Development/Shake/Progress.hi), and the longest traced command takes 3.12s (ghc).
> - Last run gave an average parallelism of 2.02 times over 25.76s.
>   Build completed in 0:01m
>   ## BUILD self
>   Writing report to output/self/report.html
>   Build completed in 0:01m
>   ## FINISHED TESTING self
>   ## BUILD c test
>   ## TESTING c
>   ## BUILD c --abbrev=output=$OUT -j3
>   # gcc (for $OUT/c/constants.c.o)
>   # gcc (for $OUT/c/main.c.o)
>   Error when running Shake build system:
> - output/c/Main.exe
> - output/c/constants.c.o
>   user error (Development.Shake.cmd, system command failed
>   Command: gcc -MM src/Test/C/constants.c
>   gcc: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory))
> 
> TESTS FAILED
> Test suite shake-test: FAIL
> Test suite logged to: dist/test/shake-0.14.3-shake-test.log
> 0 of 1 test suites (0 of 1 test cases) passed.
> builder for ‘/nix/store/6x187c62caidkd7x90ib70b4b3pyir27-haskell-shake-ghc7.8.4-0.14.3-shared.drv’ failed with exit code 1
> error: build of ‘/nix/store/6x187c62caidkd7x90ib70b4b3pyir27-haskell-shake-ghc7.8.4-0.14.3-shared.drv’ failed
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5843#issuecomment-72465903.
