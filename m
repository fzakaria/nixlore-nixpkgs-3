From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go tests fail on macOS/darwin
Date: Wed, 27 Mar 2019 19:14:17 +0000
Message-ID: <58457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58457
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing go on macOS fails while running tests.

### Steps to reproduce

```
$ nix-env -iA nixpkgs.go
...
ok      regexp/syntax   1.365s
--- FAIL: TestSpuriousWakeupsNeverHangSemasleep (2.88s)
    semasleep_test.go:77: Program failed to return on time and has to be killed, issue #27520 still exists
FAIL
FAIL    runtime 66.939s
ok      runtime/debug   0.109s
...
2019/03/27 16:53:39 Failed: exit status 1
builder for '/nix/store/3gj6zkc2i29dlm9amid7a5yx2xndz095-go-1.12.drv' failed with exit code 1
error: build of '/nix/store/3gj6zkc2i29dlm9amid7a5yx2xndz095-go-1.12.drv' failed
```

## Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(ssorensen): `"nixpkgs-19.09pre173445.796a8764ab8"`
 - nixpkgs: `/Users/ssorensen/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58457
