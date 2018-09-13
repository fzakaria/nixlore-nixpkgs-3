From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 18:55:06 +0000
Message-ID: <46619.c421114333@nixpkgs.nixlore.dev>
In-Reply-To: <46619@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#issuecomment-421114333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46619&attempt_id=7efc34bf-4529-4137-aee2-7022adf18900)

Attempted: papi

Partial log (click to expand)
```
clang -I../testlib -I.. -I. -DNEED_FFSLL -O2  -c display_error.c
clang -I../testlib -I.. -I. -DNEED_FFSLL -O2  -c instructions_testcode.c
clang -o cycles_validation cycles_validation.o ../testlib/libtestlib.a display_error.o instructions_testcode.o ../libpapi.a  -lrt
ld: library not found for -lrt
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile.recipies:43: cycles_validation] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-papi-5.6.0.drv-0/icl-papi-31d2ae8200ba/src/validation_tests'
make: *** [Makefile.inc:237: validation_tests] Error 2
builder for '/nix/store/sf5pksvfa18cgpizbjilm6krkx1p00yz-papi-5.6.0.drv' failed with exit code 2
error: build of '/nix/store/sf5pksvfa18cgpizbjilm6krkx1p00yz-papi-5.6.0.drv' failed
```
