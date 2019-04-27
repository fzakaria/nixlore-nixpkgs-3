From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bind update (9.12.4-P1) build failure on aarch64
Date: Sat, 27 Apr 2019 02:27:09 +0000
Message-ID: <60301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60301
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVE fix in #60249, allegedly, is causing issues with aarch64 builds.

 * https://seclists.org/oss-sec/2019/q2/64

This is holding back iso and sd_image for aarch64, thus holding back channel updates for unstable. Once backported (I feel it should be, being a CVE fix) this'll hold 19.03 back too.

Not sure where to go from here, though I'm not sure the previously linked e-mail is a good report enough for upstream.

[The failure on ofborg](https://logs.nix.ci/?key=nixos/nixpkgs.60249&attempt_id=7c23b89c-44ed-4727-a0bf-5fcf87b44efc) and [the check page](https://github.com/NixOS/nixpkgs/pull/60249/checks?check_run_id=111594598).

Here's the failure from the hydra log:

```
libtool: link: gcc -I/build/bind-9.12.4-P1 -I../.. -I./include -I./unix/include -I. -I/build/bind-9.12.4-P1/lib/ns/include -I../../lib/ns/include -I/build/bind-9.12.4-P1/lib/dns/include -I../../lib/dns/include -I/build/bind-9.12.4-P1/lib/bind9/include -I../../lib/bind9/include -I/build/bind-9.12.4-P1/lib/isccfg/include -I../../lib/isccfg/include -I/build/bind-9.12.4-P1/lib/isccc/include -I../../lib/isccc/include -I/build/bind-9.12.4-P1/lib/isc/include -I../../lib/isc -I../../lib/isc/include -I../../lib/isc/unix/include -I../../lib/isc/pthreads/include -I../../lib/isc/noatomic/include -I/nix/store/z3d9c33wjsd51v39qgqpqx55j9avg9a8-openssl-1.0.2r-dev/include -D_REENTRANT -DOPENSSL -DDIG_SIGCHASE=1 -D_GNU_SOURCE -g -O2 -I/nix/store/k9asakbdl56ggq9lipfxsfxhgr9hfs8d-libxml2-2.9.9-dev/include/libxml2 -W -Wall -Wmissing-prototypes -Wcast-qual -Wwrite-strings -Wformat -Wpointer-arith -fno-strict-aliasing -fno-delete-null-pointer-checks -o .libs/named .libs/builtin.o .libs/config.o .libs/control.o .libs/controlconf.o .libs/fuzz.o .libs/log.o .libs/logconf.o .libs/main.o .libs/server.o .libs/statschannel.o .libs/tkeyconf.o .libs/tsigconf.o .libs/zoneconf.o unix/.libs/os.o unix/.libs/dlz_dlopen_driver.o  ../../lib/ns/.libs/libns.so -L/nix/store/z3d9c33wjsd51v39qgqpqx55j9avg9a8-openssl-1.0.2r-dev/lib -L/nix/store/x4lfgvbnlq88ynk0dzv1kxyg43s3dnqy-libxml2-2.9.9/lib ../../lib/dns/.libs/libdns.so ../../lib/bind9/.libs/libbind9.so /build/bind-9.12.4-P1/lib/isccfg/.libs/libisccfg.so ../../lib/isccfg/.libs/libisccfg.so /build/bind-9.12.4-P1/lib/dns/.libs/libdns.so ../../lib/isccc/.libs/libisccc.so /build/bind-9.12.4-P1/lib/isc/.libs/libisc.so ../../lib/isc/.libs/libisc.so -lcrypto -lcap -lpthread /nix/store/x4lfgvbnlq88ynk0dzv1kxyg43s3dnqy-libxml2-2.9.9/lib/libxml2.so -lz -lm -ldl -Wl,-rpath -Wl,/nix/store/7alp97b2r0bg940vxjj3zrlx284nz2nw-bind-9.12.4-P1-lib/lib -Wl,-rpath -Wl,/nix/store/x4lfgvbnlq88ynk0dzv1kxyg43s3dnqy-libxml2-2.9.9/lib
/nix/store/kbz28l7mjcj1s1fpmn1k8n4dhn90lp5r-binutils-2.31.1/bin/ld: ../../lib/ns/.libs/libns.so: undefined reference to `isc_atomic_xadd'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:539: named] Error 1
make[2]: Leaving directory '/build/bind-9.12.4-P1/bin/named'
make[1]: *** [Makefile:79: subdirs] Error 1
make[1]: Leaving directory '/build/bind-9.12.4-P1/bin'
make: *** [Makefile:88: subdirs] Error 1
builder for '/nix/store/jc246n4ky0s4ni2sckm7fhqrrqnr9w9b-bind-9.12.4-P1.drv' failed with exit code 2
```

---

cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60301
