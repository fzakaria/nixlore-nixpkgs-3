From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linking errors on `staging-next`, missing flags
Date: Fri, 28 Dec 2018 08:31:35 +0000
Message-ID: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following issue can be seen on several builds:

https://nix-cache.s3.amazonaws.com/log/piwrmvacwqvzhqa4j2idmrxbz4xcrd6g-timemachine-0.3.1.drv
```
/nix/store/bxgwclk8kjjczlrkilwb12jhcm0n8syk-binutils-2.30/bin/ld: meters.o: undefined reference to symbol 'log10@@GLIBC_2.2.5'
/nix/store/p8fyjvz3djclmndwxjfcj7zkmx89wniw-glibc-2.27/lib/libm.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:364: timemachine] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:368: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:309: all] Error 2
builder for '/nix/store/piwrmvacwqvzhqa4j2idmrxbz4xcrd6g-timemachine-0.3.1.drv' failed with exit code 2
```

https://nix-cache.s3.amazonaws.com/log/i0h4pfb327cjc8dmp0ypbqzrvsw5ykip-lash-0.5.4.drv
```
/nix/store/bxgwclk8kjjczlrkilwb12jhcm0n8syk-binutils-2.30/bin/ld: lashd-alsa_mgr.o: undefined reference to symbol 'pthread_cancel@@GLIBC_2.2.5'
/nix/store/p8fyjvz3djclmndwxjfcj7zkmx89wniw-glibc-2.27/lib/libpthread.so.0: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:340: lashd] Error 1
make[2]: Leaving directory '/build/lash-0.5.4/lashd'
make[1]: *** [Makefile:327: all-recursive] Error 1
make[1]: Leaving directory '/build/lash-0.5.4'
make: *** [Makefile:237: all] Error 2
builder for '/nix/store/i0h4pfb327cjc8dmp0ypbqzrvsw5ykip-lash-0.5.4.drv' failed with exit code 2
```

https://nix-cache.s3.amazonaws.com/log/agp0brdp9s78w8j1zxpg0xwqwrayg4gw-tangogps-0.99.2.drv
```
/nix/store/bxgwclk8kjjczlrkilwb12jhcm0n8syk-binutils-2.30/bin/ld: callbacks.o: undefined reference to symbol 'acos@@GLIBC_2.2.5'
/nix/store/p8fyjvz3djclmndwxjfcj7zkmx89wniw-glibc-2.27/lib/libm.so.6: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:353: tangogps] Error 1
make[2]: Leaving directory '/build/tangogps-0.99.2/src'
make[1]: *** [Makefile:376: all-recursive] Error 1
make[1]: Leaving directory '/build/tangogps-0.99.2'
make: *** [Makefile:285: all] Error 2
builder for '/nix/store/agp0brdp9s78w8j1zxpg0xwqwrayg4gw-tangogps-0.99.2.drv' failed with exit code 2
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53001
