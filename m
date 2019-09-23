From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 23 Sep 2019 07:52:52 +0000
Message-ID: <67187.c533994381@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-533994381
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing the build of this as well, and I noticed when enabling `make check`, it doesn't use all the cores. Now I see that in this documentation https://github.com/Intel-HLS/TileDB/wiki/Building-TileDB we can use `-j` to set the number of parallel cores. Is there a corresponding setting here for Nix builds when using `make check`? Because all my other builds use all cores when monitoring htop.

Also I can corroborate and reproduce the errors experienced by @Rakesh4G.

The final output after enabling `make check` is this section:

```
===============================================================================
test cases:     371 |     365 passed |   6 failed
assertions: 1562231 | 1562125 passed | 106 failed



0% tests passed, 1 tests failed out of 1

Total Test time (real) =  19.37 sec

The following tests FAILED:
          1 - tiledb_unit (Failed)
Errors while running CTest
make[7]: *** [test/CMakeFiles/check.dir/build.make:57: test/CMakeFiles/check] Error 8
make[6]: *** [CMakeFiles/Makefile2:1880: test/CMakeFiles/check.dir/all] Error 2
make[5]: *** [CMakeFiles/Makefile2:1887: test/CMakeFiles/check.dir/rule] Error 2
make[4]: *** [Makefile:942: check] Error 2
make[3]: *** [CMakeFiles/check.dir/build.make:57: CMakeFiles/check] Error 2
make[2]: *** [CMakeFiles/Makefile2:161: CMakeFiles/check.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:168: CMakeFiles/check.dir/rule] Error 2
make: *** [Makefile:157: check] Error 2
builder for '/nix/store/1lrag40zjjygjhd505rs8vxkr5ifafxx-tiledb.drv' failed with exit code 2
error: build of '/nix/store/1lrag40zjjygjhd505rs8vxkr5ifafxx-tiledb.drv' failed
```
