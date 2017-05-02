From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim: 0.1.7 -> 0.2.0
Date: Tue, 02 May 2017 15:05:16 +0000
Message-ID: <25438.c298663140@nixpkgs.nixlore.dev>
In-Reply-To: <25438@nixpkgs.nixlore.dev>
References: <25438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25438#issuecomment-298663140
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are also failing here against unstable:
```
Test project /tmp/nix-build-neovim-qt-0.2.7.drv-0/neovim-qt-v0.2.7-src/build/test
    Start 1: tst_neovimobject
1/6 Test #1: tst_neovimobject .................   Passed    1.52 sec
    Start 2: tst_neovimconnector
2/6 Test #2: tst_neovimconnector ..............***Failed   25.38 sec
    Start 3: tst_callallmethods
3/6 Test #3: tst_callallmethods ...............***Failed    5.00 sec
    Start 4: tst_encoding
4/6 Test #4: tst_encoding .....................***Failed    1.51 sec
    Start 5: tst_msgpackiodevice
5/6 Test #5: tst_msgpackiodevice ..............   Passed    0.02 sec
    Start 6: tst_input
6/6 Test #6: tst_input ........................   Passed    0.01 sec

50% tests passed, 3 tests failed out of 6

Total Test time (real) =  33.44 sec

The following tests FAILED:
          2 - tst_neovimconnector (Failed)
          3 - tst_callallmethods (Failed)
          4 - tst_encoding (Failed)
Errors while running CTest
```
