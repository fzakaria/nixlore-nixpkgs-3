From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xz build failure when using custom store location
Date: Tue, 30 Jan 2018 13:00:01 +0000
Message-ID: <34419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34419
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `xz` package fails to builds when using Nix Unstable and a custom store location on a non-NixOS system.

```
make[2]: Leaving directory '/build/xz-5.2.3/tests'
make  check-TESTS
make[2]: Entering directory '/build/xz-5.2.3/tests'
PASS: test_check
PASS: test_stream_flags
PASS: test_filter_flags
PASS: test_block_header
PASS: test_index
PASS: test_bcj_exact_size
/build/xz-5.2.3/src/xz/.libs/lt-xz: ./files/good-*.xz: No such file or directory
Good file failed: ./files/good-*.xz
FAIL: test_files.sh
test_compress.sh:
  generated_abc.............
  generated_random.............
  generated_text.............
  prepared_*/build/xz-5.2.3/src/xz/.libs/lt-xz: ./compress_prepared_*: No such file or directory
Compressing failed: -1 ./compress_prepared_*
FAIL: test_compress.sh
PASS: test_scripts.sh
=========================================
2 of 9 tests failed
Please report to lasse.collin@tukaani.org
=========================================
Makefile:592: recipe for target 'check-TESTS' failed
make[2]: *** [check-TESTS] Error 1
make[2]: Leaving directory '/build/xz-5.2.3/tests'
Makefile:715: recipe for target 'check-am' failed
make[1]: *** [check-am] Error 2
make[1]: Leaving directory '/build/xz-5.2.3/tests'
Makefile:613: recipe for target 'check-recursive' failed
make: *** [check-recursive] Error 1
```

### Steps to reproduce
```
nix build -A xz
```

## Technical details

- nix-env (Nix) 1.12pre5873_b76e282d build from:
- Nixpkgs 17.09 at c2b668ee7264000b10d554754150ea9305b6ef3d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34419
