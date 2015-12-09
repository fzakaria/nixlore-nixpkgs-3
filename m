From: "Szczyp" <Szczyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee starts xorg with log file in nix store
Date: Wed, 09 Dec 2015 17:49:02 +0000
Message-ID: <11530.c163337601@nixpkgs.nixlore.dev>
In-Reply-To: <11530@nixpkgs.nixlore.dev>
References: <11530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11530#issuecomment-163337601
X-GitHub-Login: Szczyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what i got with `buildPhase`.

```
src/bbrun.c: In function ‘bb_run_fork’:
src/bbrun.c:162:81: error: ‘ret’ undeclared (first use in this function)
     bb_log(LOG_DEBUG, "Process %s started via bb_run_fork, PID %i.\n", argv[0], ret);
                                                                                 ^
src/bbrun.c:162:81: note: each undeclared identifier is reported only once for each function it appears in
Makefile:577: recipe for target 'src/bbrun.o' failed
make: *** [src/bbrun.o] Error 1
```

When I use `nix-env -f . -iA pkgs.bumblebee` from nixpkgs source dir it builds and the error is the same as before.
