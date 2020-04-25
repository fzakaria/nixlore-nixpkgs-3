From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Sat, 25 Apr 2020 17:57:16 +0000
Message-ID: <85982.c619417598@nixpkgs.nixlore.dev>
In-Reply-To: <85982@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#issuecomment-619417598
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build. I tested with nix-review and manually.

```
❯ nix-build -A bat-extras
these derivations will be built:
  /nix/store/1gxi6iqpf7y743grqr8gg4z6y7i3dw97-bat-extras-20200408.drv
  /nix/store/0yhja69mi61xw49xm2gw313z4dpn54c6-bat-extras-batgrep-20200408.drv
  /nix/store/cknfmj8xfqgf7g6i4sscpwl3aqd2njgr-bat-extras-batgrep-20200408.drv
  /nix/store/f5kiyrbmmjvxnpgbkp8dnncmm5i4cbfm-bat-extras-batgrep-20200408.drv
  /nix/store/mwbza033kvnxclgvr04w71pfqfqrkc1r-bat-extras-batgrep-20200408.drv
building '/nix/store/1gxi6iqpf7y743grqr8gg4z6y7i3dw97-bat-extras-20200408.drv'...
unpacking sources
unpacking source archive /nix/store/mp8aadl3sfy1lx8w1i0dk7gipr1wv1qr-source
source root is source
patching sources
patching script interpreter paths in test.sh .test-framework/bin/best.sh
test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z1l2n01xdfcm9bkkir83c32mkpvv51zq-bash-4.4-p23/bin/bash"
.test-framework/bin/best.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/z1l2n01xdfcm9bkkir83c32mkpvv51zq-bash-4.4-p23/bin/bash"
building
This will not install the script.
Use --install for a global install.

Preparing scripts...
Building scripts...
    [1/4] /build/source/src/batgrep.sh
          Reading...
          Preprocessing...
          Minifying...
          Compressing [skipped]
          Building...
          Installing [skipped]
    [2/4] /build/source/src/batman.sh
          Reading...
          Preprocessing...
          Minifying...
          Compressing [skipped]
          Building...
          Installing [skipped]
    [3/4] /build/source/src/batwatch.sh
          Reading...
          Preprocessing...
          Minifying...
          Compressing [skipped]
          Building...
          Installing [skipped]
    [4/4] /build/source/src/prettybat.sh
          Reading...
          Preprocessing...
          Minifying...
          Compressing [skipped]
          Building...
          Installing [skipped]
running tests
--------------------------------------------------------------------------------
| Test Suite: lib_pager                                                        |
--------------------------------------------------------------------------------
[FAIL] env_bat_pager        :: Exited with code 126.
[FAIL] less_args            :: Exited with code 126.
[FAIL] less_detection       :: Expectation failed: [ less_but_renamed = less ]
[FAIL] less_version         :: Expectation failed: [ 0 = 473 ]
 ....                       :: Expectation failed: [ 0 = 551 ]

Totals:
    PASS: 0 / 4
    FAIL: 4 / 4
--------------------------------------------------------------------------------
| Test Suite: lib_opt                                                          |
--------------------------------------------------------------------------------
[PASS] long                 :: 3 ms
[PASS] long_value_explicit  :: 4 ms
[PASS] long_value_implicit  :: 3 ms
[PASS] short_value_explicit :: 4 ms
[PASS] short_value_implicit :: 4 ms

Totals:
    PASS: 5 / 5
    FAIL: 0 / 5

ALL TESTS PASSED.
--------------------------------------------------------------------------------
| Test Suite: lib_version                                                      |
--------------------------------------------------------------------------------
[PASS] compare_eq           :: 5 ms
[PASS] compare_ge           :: 5 ms
[PASS] compare_gt           :: 5 ms
[PASS] compare_le           :: 6 ms
[PASS] compare_lt           :: 4 ms
[PASS] compare_ne           :: 4 ms

Totals:
    PASS: 6 / 6
    FAIL: 0 / 6

ALL TESTS PASSED.
builder for '/nix/store/1gxi6iqpf7y743grqr8gg4z6y7i3dw97-bat-extras-20200408.drv' failed with exit code 2
cannot build derivation '/nix/store/0yhja69mi61xw49xm2gw313z4dpn54c6-bat-extras-batgrep-20200408.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0yhja69mi61xw49xm2gw313z4dpn54c6-bat-extras-batgrep-20200408.drv', '/nix/store/cknfmj8xfqgf7g6i4sscpwl3aqd2njgr-bat-extras-batgrep-20200408.drv', '/nix/store/f5kiyrbmmjvxnpgbkp8dnncmm5i4cbfm-bat-extras-batgrep-20200408.drv', '/nix/store/mwbza033kvnxclgvr04w71pfqfqrkc1r-bat-extras-batgrep-20200408.drv' failed
```
