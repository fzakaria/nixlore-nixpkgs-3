From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libgcrypt "make check" fails on OS X 10.11
Date: Sat, 12 Sep 2015 11:20:14 +0000
Message-ID: <9818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9818
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partial build log:

<pre>
PASS: version
PASS: mpitests
PASS: tsexp
PASS: t-convert
PASS: t-mpi-bit
PASS: t-mpi-point
PASS: curves
PASS: t-lock
PASS: prime
PASS: basic
PASS: keygen
PASS: pubkey
PASS: hmac
PASS: hashtest
PASS: t-kdf
PASS: keygrip
PASS: fips186-dsa
PASS: aeswrap
PASS: pkcs1v2
dyld: Library not loaded: /nix/store/g18vsy0lg78yj97ysdmql61pwp6q5n0k-libgcrypt-1.6.4/lib/libgcrypt.20.dylib
  Referenced from: /Users/dhess/tmp/libgcrypt-1.6.4/tests/.libs/random
  Reason: image not found
random: running '/Users/dhess/tmp/libgcrypt-1.6.4/tests/.libs/random --in-recursion --early-rng-check' failed
FAIL: random
</pre>

Each test is wrapped with a script to pick up libgcrypt.20.dylib from src/.libs, rather than the final install location (which does not exist yet when "make check" is run).

This works fine for all tests except the "random" test. The "random" test fails because tests/random.c forks itself multiple times; the original exec from the wrapper script succeeds, but subsequent forks fail, so the fork does not appear to be picking up the DYLD_LIBRARY_PATH set by the wrapper.

(I wonder if this has to do with the recent fix for CVE-2015-3760 and not 10.11 specifically. Can someone running 10.10.5 try to reproduce the problem?)

Because it's a crypto library, disabling "make check" does not seem like a good solution. Maybe the "make check" tests should be moved to the installCheckPhase.

This has been reported upstream, and is also being tracked in Homebrew.

https://bugs.gnupg.org/gnupg/issue2056
https://github.com/Homebrew/homebrew/issues/41599

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9818
