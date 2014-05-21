From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu4c installs correctly, but is broken on Darwin (can't find data files)
Date: Wed, 21 May 2014 03:43:37 +0000
Message-ID: <2687.c43709494@nixpkgs.nixlore.dev>
In-Reply-To: <2687@nixpkgs.nixlore.dev>
References: <2687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2687#issuecomment-43709494
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the cause:

```
gcc: error: unrecognized command line option '-install_namelibicudata.52.dylib'
-- return status = 256
Error generating library file. Failed command: gcc -dynamiclib -dynamic -O2 -std=c99 -Wall -pedantic -Wshadow -Wpointer-arith -Wmissing-prototypes -Wwrite-strings      -o ../lib/libicudata.52.1.dylib ./out/tmp/icudt52l_dat.o -Wl,-compatibility_version -Wl,52 -Wl,-current_version -Wl,52.1 -install_namelibicudata.52.dylib  
Error generating assembly code for data.
pkgdata: gcc -DU_ATTRIBUTE_DEPRECATED=   -DU_HAVE_ATOMIC=1  -O2 -std=c99 -Wall -pedantic -Wshadow -Wpointer-arith -Wmissing-prototypes -Wwrite-strings   -fno-common -c -I../common -I../common  -dynamic -o ./out/tmp/icudt52l_dat.o ./out/tmp/icudt52l_dat.s
```

This error doesn't happen with Homebrew, which has a number of differences: it uses OSX-installed `make` and `clang` for the compiler. Currently investigating which of those (if either) is the culprit.
