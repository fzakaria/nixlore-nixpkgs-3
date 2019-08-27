From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Tue, 27 Aug 2019 05:03:09 +0000
Message-ID: <67187.c525138461@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-525138461
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @tdenniston , Thanks again. it moved further but still failing at:

`[ 90%] Building CXX object test/CMakeFiles/tiledb_unit.dir/src/unit-vfs.cc.o
/build/TileDB-2958fb5/test/src/unit-vfs.cc: In function 'void ____C_A_T_C_H____T_E_S_T____0()':
/build/TileDB-2958fb5/test/src/unit-vfs.cc:118:20: error: unused variable 'batch_bytes' [-Werror=unused-variable]
     const unsigned batch_bytes = 13;
                    ^~~~~~~~~~~
/build/TileDB-2958fb5/test/src/unit-vfs.cc:176:20: error: unused variable 'batch_bytes' [-Werror=unused-variable]
     const unsigned batch_bytes = 13;
                    ^~~~~~~~~~~
/build/TileDB-2958fb5/test/src/unit-vfs.cc:200:20: error: unused variable 'batch_bytes' [-Werror=unused-variable]
     const unsigned batch_bytes = 13;
                    ^~~~~~~~~~~
cc1plus: all warnings being treated as errors
make[7]: *** [test/CMakeFiles/tiledb_unit.dir/build.make:817: test/CMakeFiles/tiledb_unit.dir/src/unit-vfs.cc.o] Error 1
`

Also i had tried to do this change on my local branch forked from your branch to see if any other issue is still there. **The result is tiledb_unit build is successful after above mentioned change.**

Now during execution my test run is failing for few test cases Full log -->
[tiledb_unit_run_error.txt](https://github.com/NixOS/nixpkgs/files/3544543/tiledb_unit_run_error.txt)
 :

===================================================================
**test cases:     371 |     365 passed |   6 failed**
**assertions: 1508424 | 1508163 passed | 261 failed**
0% tests passed, 1 tests failed out of 1

Total Test time (real) =  19.06 sec

The following tests FAILED:
          1 - tiledb_unit (Failed)
Errors while running CTest

I assume mostof them are failing due to same issue : 
/build/TileDB-b95b40d/test/src/unit-capi-consolidation.cc:1883: FAILED:
**CHECK( a[i] == c_a[i] ) with expansion:  -2147483648 == 315 (0x13b)**
