From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Go does not build
Date: Thu, 13 Jul 2017 14:00:45 +0000
Message-ID: <27357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27357
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It would seem that Go no longer builds due to tests failing.

Tail of the build log:
```
##### ../misc/cgo/testasan

##### ../misc/cgo/testsanitizers
./test.bash: line 18: sysctl: command not found
skipping msan tests: cc -fsanitize=memory not supported
FATAL: ThreadSanitizer: unexpected memory mapping 0x7350b0aa6000-0x7350b0df8000
exit status 1
FAIL: tsan.go
FATAL: ThreadSanitizer: unexpected memory mapping 0x7172fc7b1000-0x7172fcb03000
exit status 1
FAIL: tsan2.go
FATAL: ThreadSanitizer: unexpected memory mapping 0x79b462e30000-0x79b463182000
exit status 1
FAIL: tsan3.go
signal: segmentation fault
FAIL: tsan4.go
FATAL: ThreadSanitizer: unexpected memory mapping 0x7cf4102be000-0x7cf410610000
exit status 1
FAIL: tsan8.go
FATAL: ThreadSanitizer: unexpected memory mapping 0x751055ad3000-0x751055e25000
exit status 1
FAIL: tsan9.go
skipping remaining TSAN tests: GCC version 5 (older than 7)
2017/07/13 13:56:16 Failed: exit status 1

##### ../misc/cgo/errors

##### ../misc/cgo/testsigfwd

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok  	_/nix/store/pkg1f6bzs1bs0waq45vnqlsp24zxg4sp-go-1.8.3/share/go/test/bench/go1	1.821s

##### ../test
skipped due to earlier error
skipped due to earlier error
skipped due to earlier error
skipped due to earlier error
skipped due to earlier error
2017/07/13 13:56:19 FAILED
builder for ‘/nix/store/bcrb9l0kqxps62xj68w1rrqccaihzx0r-go-1.8.3.drv’ failed with exit code 1
error: build of ‘/nix/store/bcrb9l0kqxps62xj68w1rrqccaihzx0r-go-1.8.3.drv’ failed
```

### Steps to reproduce
- Get master @ d518096abc9ba779d70ad86b4d49304239a4a759
- `nix-build -A go`

## Technical details

* System: 17.09.git.1434128 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.09pre110736.387256c0f2"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27357
