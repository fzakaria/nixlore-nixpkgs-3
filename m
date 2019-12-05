From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: 2.4.1 -> 2.4.2
Date: Thu, 05 Dec 2019 17:04:43 +0000
Message-ID: <74453.c562221046@nixpkgs.nixlore.dev>
In-Reply-To: <74453@nixpkgs.nixlore.dev>
References: <74453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74453#issuecomment-562221046
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this update error build chrony:
```
builder for '/nix/store/9drp1fbgr817lb5r5rp8xjp2h3cvxdp8-chrony-3.5.drv' failed with exit code 2; last 10 log lines:
  gcc -O2 -g -D_FORTIFY_SOURCE=2 -fPIE -fstack-protector-strong --param=ssp-buffer-size=4 -Wmissing-prototypes -Wall -pthread -I/nix/store/qrq5sz7p3yjz50b7lr7139wc80ymfk9n-nss-3.47.1-dev/include/nss -I/nix/store/m5ra1lf1x8cqabjnkh2sxr2hm080ikgx-nspr-4.23-dev/include -c hash_nss.c
  gcc -O2 -g -D_FORTIFY_SOURCE=2 -fPIE -fstack-protector-strong --param=ssp-buffer-size=4 -Wmissing-prototypes -Wall -pthread -I/nix/store/qrq5sz7p3yjz50b7lr7139wc80ymfk9n-nss-3.47.1-dev/include/nss -I/nix/store/m5ra1lf1x8cqabjnkh2sxr2hm080ikgx-nspr-4.23-dev/include -c sys_generic.c
  gcc -O2 -g -D_FORTIFY_SOURCE=2 -fPIE -fstack-protector-strong --param=ssp-buffer-size=4 -Wmissing-prototypes -Wall -pthread -I/nix/store/qrq5sz7p3yjz50b7lr7139wc80ymfk9n-nss-3.47.1-dev/include/nss -I/nix/store/m5ra1lf1x8cqabjnkh2sxr2hm080ikgx-nspr-4.23-dev/include -c sys_linux.c
  In file included from sys_linux.c:42:
  sys_linux.c: In function 'SYS_Linux_EnableSystemCallFilter':
  sys_linux.c:506:38: error: '__SNR_ppoll' undeclared (first use in this function)
       SCMP_SYS(pipe2), SCMP_SYS(poll), SCMP_SYS(ppoll), SCMP_SYS(pselect6), SCMP_SYS(read),
                                        ^~~~~~~~
  sys_linux.c:506:38: note: each undeclared identifier is reported only once for each function it appears in
  make: *** [Makefile:108: sys_linux.o] Error 1
[0 built (1 failed)]
error: build of '/nix/store/9drp1fbgr817lb5r5rp8xjp2h3cvxdp8-chrony-3.5.drv' failed
```
