From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 04:54:51 +0000
Message-ID: <48286.c430100434@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430100434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=0b75cf83-5b2e-40c9-9716-85c32addcf05)

Attempted: pkgsCross.arduino-uno.hello

Partial log (click to expand)
```
 #include_next <limits.h>  /* recurse down to the real one */
               ^~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:1658: lib/c-strcasecmp.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hello-2.10-avr.drv-0/hello-2.10'
make[1]: *** [Makefile:1878: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-hello-2.10-avr.drv-0/hello-2.10'
make: *** [Makefile:1413: all] Error 2
builder for '/nix/store/kvl688caam66mqxpq5whqbdwxmckg8qi-hello-2.10-avr.drv' failed with exit code 2
error: build of '/nix/store/kvl688caam66mqxpq5whqbdwxmckg8qi-hello-2.10-avr.drv' failed
```
