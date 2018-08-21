From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchelf: 0.10-pre-20180108 -> 0.10-pre-20180509, minor touchup
Date: Tue, 21 Aug 2018 22:38:12 +0000
Message-ID: <45449.c414844067@nixpkgs.nixlore.dev>
In-Reply-To: <45449@nixpkgs.nixlore.dev>
References: <45449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45449#issuecomment-414844067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45449&attempt_id=66d309b5-b617-4b34-9e5f-9291b0ebd3a0)

Attempted: patchelfUnstable

Partial log (click to expand)
```
const char __invoke_dynamic_linker__[] __attribute__ ((section (".interp"))) = "/foo/bar";
                                                                ^
1 error generated.
make[2]: *** [Makefile:494: foo.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-patchelf-0.10-pre-20180509.drv-0/source/tests'
make[1]: *** [Makefile:710: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-patchelf-0.10-pre-20180509.drv-0/source/tests'
make: *** [Makefile:436: check-recursive] Error 1
builder for '/nix/store/l1pi72y5gipxdsfv16ij9fh2rmmzkd15-patchelf-0.10-pre-20180509.drv' failed with exit code 2
error: build of '/nix/store/l1pi72y5gipxdsfv16ij9fh2rmmzkd15-patchelf-0.10-pre-20180509.drv' failed
```
