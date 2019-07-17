From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Wed, 17 Jul 2019 17:30:10 +0000
Message-ID: <64962.c512446509@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#issuecomment-512446509
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing for Darwin on ofborg. I forgot my Darwin at home so I cannot test this today.

cc @jonringer @FRidh @mwilsoninsight
```
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
[  1%] Built target format
Scanning dependencies of target h3
[  2%] Building C object CMakeFiles/h3.dir/src/h3lib/lib/algos.c.o
/tmp/nix-build-h3-3.4.4.drv-0/source/src/h3lib/include/geoCoord.h:25:10: error: 'stdio.h' file not found [clang-diagnostic-error]
#include <stdio.h>
         ^
1 error generated.
Error while processing /tmp/nix-build-h3-3.4.4.drv-0/source/src/h3lib/lib/algos.c.
Found compiler error(s).
make[2]: *** [CMakeFiles/h3.dir/build.make:63: CMakeFiles/h3.dir/src/h3lib/lib/algos.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1062: CMakeFiles/h3.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/mys53r7xganp0k9z2qqa7x04avh3sr7k-h3-3.4.4.drv' failed with exit code 2
cannot build derivation '/nix/store/4ln2ahr9sd2b8s3g4349apcsb601rbkc-python3.7-h3-3.4.3.drv': 1 dependencies couldn't be built
```
