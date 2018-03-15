From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccache: Test Fails, Installation Impossible
Date: Thu, 15 Mar 2018 10:57:06 +0000
Message-ID: <37091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37091
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, 
maybe I am handling somehting wrong, but when I try to install ccache, it errors with:
```
test/main
PASSED: 479 assertions, 94 tests, 10 suites
CC='gcc' ./test.sh
./test.sh: line 3516: which: command not found
Compiler:         gcc ()
Compiler version: gcc (GCC) 7.3.0

Running test suite base......................................................
Running test suite nocpp2......................................................
Skipped test suite multi_arch [multiple -arch options not supported on Linux]
Skipped test suite serialize_diagnostics [--serialize-diagnostics not supported by compiler]
Running test suite debug_prefix_map..
FAILED

Test suite:     debug_prefix_map
Test case:      Multiple -fdebug-prefix-map
Failure reason: Relocation (name) not found in test.o

ccache -s:
cache directory                     /tmp/nix-build-ccache-3.3.5.drv-0/ccache-3.3.5/testdir.7115/.ccache
primary config                      /tmp/nix-build-ccache-3.3.5.drv-0/ccache-3.3.5/testdir.7115/ccache.conf
secondary config      (readonly)
cache hit (direct)                     0
cache hit (preprocessed)               0
cache miss                             1
cache hit rate                      0.00 %
cleanups performed                     0
files in cache                         2
cache size                           8.2 kB
max cache size                       5.0 GB

Test data and log file have been left in testdir.7115
make: *** [Makefile:104: test] Error 1
builder for ‘/nix/store/9a0agkaq7amqjvq6ay3bx4bdpnn0xs5c-ccache-3.3.5.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/dnj9nc8v458y0qswsy9bdsf2rbbwg55d-nix-ccache.pl.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2sp4gz8gdff0770x5zcgf559hf83kcyx-nixos-system-nixos--18.03pre129076.831ef4756e3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2sp4gz8gdff0770x5zcgf559hf83kcyx-nixos-system-nixos--18.03pre129076.831ef4756e3.drv’ failed

```

It would be very helpful, if this issue can be resolved.
Thanks a lot. 

### Steps to reproduce
Just add: ``
programs.ccache.enable = true;
`` to your `configuration.nix`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37091
