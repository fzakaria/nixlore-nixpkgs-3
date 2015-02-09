From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [GHC 7.10.1-RC2] shake and vector-algorithms test suites hang
Date: Mon, 09 Feb 2015 13:01:17 +0000
Message-ID: <6259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6259
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever nix runs ./Setup test for vector-algorithms or shake with GHC 7.10.1-RC2 the tests run forever, I left them running for 6 hours(!) on an i7 3770K. The tests don't give me any failing messages, they just run until I hit ctrl+c

GHC 7.8.4 does not have this issue

vector-algorithms
http://lpaste.net/120194

shake
http://lpaste.net/120195

strace on shake build
http://lpaste.net/120197

I originally asked for help on #ghc but pacak could not reproduce these issues, and he told me to try running shake-test directly instead of running ./Setup test (which runs runhaskell). When I overrode checkPhase to run the local binary directly the test fails immediately because it can't find a file that hasn't been created yet. (Probably created by installPhase?)

Direct run of ./dist/build/shake-test/shake-test
http://lpaste.net/120199

Direct run of the test from vector-algorithms:
http://lpaste.net/120398

Note that disabling the test suite for these 2 packages works fine, and projects that depend on them work as intended

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6259
