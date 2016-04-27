From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc fail to build on Darwin
Date: Wed, 27 Apr 2016 15:51:37 +0000
Message-ID: <15031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15031
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `rustc` package fails to build on Darwin with failures when it tries to test networking:

```
failures:
    sys::ext::net::test::basic
    sys::ext::net::test::iter
    sys::ext::net::test::test_connect_unix_datagram
    sys::ext::net::test::test_read_timeout
    sys::ext::net::test::test_read_with_timeout
    sys::ext::net::test::test_unix_datagram
    sys::ext::net::test::test_unix_datagram_recv
    sys::ext::net::test::test_unnamed_unix_datagram
    sys::ext::net::test::timeouts
    sys::ext::net::test::try_clone

test result: FAILED. 729 passed; 10 failed; 2 ignored; 0 measured

/private/var/folders/6g/7z1n53nn73s_ypxy9ypyy6yw0000gn/T/nix-build-rustc-2016-03-22-g6cc502c.drv-0/rust-6cc502c/mk/tests.mk:447: recipe for target 'tmp/check-stage2-T-x86_64-apple-darwin-H-x86_64-apple-darwin-std.ok' failed
make: *** [tmp/check-stage2-T-x86_64-apple-darwin-H-x86_64-apple-darwin-std.ok] Error 101
builder for ‘/nix/store/aa08ynri31iyaz93721y2qxihjwwq1li-rustc-2016-03-22-g6cc502c.drv’ failed with exit code 2
error: build of ‘/nix/store/aa08ynri31iyaz93721y2qxihjwwq1li-rustc-2016-03-22-g6cc502c.drv’ failed
```
### Steps to reproduce
1. Be on Mac OS X.
2. `nix-env -i rustc`
## Technical details
- System: Mac OS X 10.11.4
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre81657.9445bb2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15031
