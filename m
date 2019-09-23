From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Mon, 23 Sep 2019 07:59:14 +0000
Message-ID: <67187.c533996144@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-533996144
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get non-deterministic errors. Second time running:

```
===============================================================================
test cases:     371 |     366 passed |  5 failed
assertions: 1545280 | 1545213 passed | 67 failed



0% tests passed, 1 tests failed out of 1

Total Test time (real) =  19.77 sec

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

Could there be something random that needs to be set statically during the build/check phase?

Some snippets of where the errors are:

```
-------------------------------------------------------------------------------
C API: Test 1d dense vector
-------------------------------------------------------------------------------
/build/TileDB-0eb1eba/test/src/unit-capi-dense_vector.cc:475
...............................................................................

/build/TileDB-0eb1eba/test/src/unit-capi-dense_vector.cc:471: FAILED:
  CHECK( (buffer[0] == num_writes - 1 && buffer[1] == num_writes - 1 && buffer[2] == num_writes - 1) )
with expansion:
  false
```

```
-------------------------------------------------------------------------------
C API: Test dense array, multi-fragment reads
-------------------------------------------------------------------------------
/build/TileDB-0eb1eba/test/src/unit-capi-dense_array.cc:3912
...............................................................................

/build/TileDB-0eb1eba/test/src/unit-capi-dense_array.cc:4013: FAILED:
  CHECK( !memcmp(c_a, read_a, sizeof(c_a)) )
with expansion:
  false
```

```
-------------------------------------------------------------------------------
C API: Test advanced consolidation, overwritten fragments, deletion #1
-------------------------------------------------------------------------------
/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:4035
...............................................................................

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:2193: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  1251 (0x4e3) == 250

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:2193: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  1276 (0x4fc) == 275 (0x113)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:2193: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  1301 (0x515) == 300 (0x12c)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:4074: FAILED:
  CHECK( data.dir_num == 1 )
with expansion:
  2 == 1
```

```
-------------------------------------------------------------------------------
C API: Test consolidation, fragments that don't coincide with space tiles #1
-------------------------------------------------------------------------------
/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:3722
...............................................................................

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 248

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 249

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 250

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 251

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 252

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 253

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 254

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 255

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 256 (0x100)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 257 (0x101)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 258 (0x102)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 259 (0x103)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 260 (0x104)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 261 (0x105)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 262 (0x106)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 263 (0x107)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 264 (0x108)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 265 (0x109)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 266 (0x10a)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 267 (0x10b)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 268 (0x10c)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 269 (0x10d)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 270 (0x10e)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 271 (0x10f)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 272 (0x110)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 273 (0x111)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 274 (0x112)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 275 (0x113)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 276 (0x114)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 277 (0x115)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 278 (0x116)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 279 (0x117)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 280 (0x118)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 281 (0x119)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 282 (0x11a)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 283 (0x11b)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 284 (0x11c)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 285 (0x11d)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 286 (0x11e)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 287 (0x11f)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 288 (0x120)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 289 (0x121)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 290 (0x122)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 291 (0x123)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 292 (0x124)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 293 (0x125)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 294 (0x126)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 295 (0x127)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 296 (0x128)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 297 (0x129)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 298 (0x12a)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 299 (0x12b)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 300 (0x12c)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 301 (0x12d)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 302 (0x12e)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 303 (0x12f)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 304 (0x130)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 305 (0x131)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 306 (0x132)

/build/TileDB-0eb1eba/test/src/unit-capi-consolidation.cc:1883: FAILED:
  CHECK( a[i] == c_a[i] )
with expansion:
  -2147483648 == 307 (0x133)
```
