From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.17.3 -> 0.18.0, enable and run unit tests
Date: Fri, 03 May 2019 15:39:08 +0000
Message-ID: <60848.r233537640@nixpkgs.nixlore.dev>
In-Reply-To: <60848@nixpkgs.nixlore.dev>
References: <60848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60848#pullrequestreview-233537640
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that
- the `sha256` hash matches what is signed by the Bitcoin Core maintainer
- this builds on my system
- adding the rapidcheck `check` dependency will result in more tests being run (f.e. `key_properties`).
- without setting  `"LC_ALL=C.UTF-8"` the tests fail with:
```
make  check-TESTS check-local
<snip>
Running 1 test case...
Entering test module "Bitcoin Test Suite"
test/fs_tests.cpp(10): Entering test suite "fs_tests"
test/fs_tests.cpp(12): Entering test case "fsbridge_fstream"
unknown location(0): fatal error: in "fs_tests/fsbridge_fstream": boost::system::system_error: boost::filesystem::path codecvt to string: error
test/fs_tests.cpp(12): last checkpoint: "fsbridge_fstream" test entry
```
Do you have an idea why `LC_ALL=C.UTF-8` must be set? When running the unit tests manually in `bin/test_bitcoin` I also have to set `LC_ALL.UTF-8` or above error will be reproduced. However, running bitcoind and bitcoin-cli seems to work fine (but I didn't do extensive tests).
