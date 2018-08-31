From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] perl: Text-Unaccent: fixup build
Date: Fri, 31 Aug 2018 10:22:05 +0000
Message-ID: <45768.c417621644@nixpkgs.nixlore.dev>
In-Reply-To: <45768@nixpkgs.nixlore.dev>
References: <45768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45768#issuecomment-417621644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45768&attempt_id=dc613ba7-366d-4d78-876a-1391c5ebf365)

Attempted: perlPackages.TextUnaccent

Partial log (click to expand)
```
                                    ^
2 warnings generated.
cc -c  -I. -fno-common -DPERL_DARWIN -mmacosx-version-min=10.10 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV -O3   -DVERSION=\"1.08\" -DXS_VERSION=\"1.08\"  "-I/nix/store/xhir85mv5mfwdkbisnx3bl9h6agjmix4-perl-5.28.0/lib/perl5/5.28.0/darwin-2level/CORE"  -DHAVE_CONFIG_H unac.c
unac.c:41:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
make: *** [Makefile:336: unac.o] Error 1
builder for '/nix/store/2mpi4lds2m0ny04hshabf1h5gzmscij3-perl5.28.0-Text-Unaccent-1.08.drv' failed with exit code 2
error: build of '/nix/store/2mpi4lds2m0ny04hshabf1h5gzmscij3-perl5.28.0-Text-Unaccent-1.08.drv' failed
```
