From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beegfs: 6.18 -> 7.0
Date: Mon, 30 Jul 2018 07:42:39 +0000
Message-ID: <44210.c408775595@nixpkgs.nixlore.dev>
In-Reply-To: <44210@nixpkgs.nixlore.dev>
References: <44210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44210#issuecomment-408775595
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

local build of `beegfs` fails with
```
[----------] 1 test from NIC
[ RUN      ] NIC.nic
/build/v7-7.0-d7fc807f40aea0e88afd714cbecee7a0dbadabf7/common/tests/TestNIC.cpp:12: Failure
Value of: list.empty()
  Actual: true
Expected: false
[  FAILED  ] NIC.nic (4 ms)
[----------] 1 test from NIC (4 ms total)

[----------] 1 test from ListTk
[ RUN      ] ListTk.advance
[       OK ] ListTk.advance (0 ms)
[----------] 1 test from ListTk (0 ms total)

[----------] 2 tests from EntryIdTk
[ RUN      ] EntryIdTk.isValidHexToken
[       OK ] EntryIdTk.isValidHexToken (0 ms)
[ RUN      ] EntryIdTk.isValidEntryIdFormat
[       OK ] EntryIdTk.isValidEntryIdFormat (0 ms)
[----------] 2 tests from EntryIdTk (0 ms total)

[----------] 5 tests from TestBitStore
[ RUN      ] TestBitStore.calculateBitBlockCount
[       OK ] TestBitStore.calculateBitBlockCount (0 ms)
[ RUN      ] TestBitStore.setSizeAndReset
[       OK ] TestBitStore.setSizeAndReset (0 ms)
[ RUN      ] TestBitStore.getter
[       OK ] TestBitStore.getter (1 ms)
[ RUN      ] TestBitStore.setter
[       OK ] TestBitStore.setter (0 ms)
[ RUN      ] TestBitStore.serialization
[       OK ] TestBitStore.serialization (5 ms)
[----------] 5 tests from TestBitStore (6 ms total)

[----------] Global test environment tear-down
[==========] 41 tests from 12 test cases ran. (5012 ms total)
[  PASSED  ] 40 tests.
[  FAILED  ] 1 test, listed below:
[  FAILED  ] NIC.nic

 1 FAILED TEST
  YOU HAVE 12 DISABLED TESTS

builder for '/nix/store/4qcf3kqq64y5fiyl4xhxqbpqd81k76ws-beegfs-7.0.drv' failed with exit code 1
error: build of '/nix/store/4qcf3kqq64y5fiyl4xhxqbpqd81k76ws-beegfs-7.0.drv' failed
```
