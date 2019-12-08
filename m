From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: 0.12.4 -> 0.12.5
Date: Sun, 08 Dec 2019 10:24:30 +0000
Message-ID: <72595.c562932008@nixpkgs.nixlore.dev>
In-Reply-To: <72595@nixpkgs.nixlore.dev>
References: <72595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72595#issuecomment-562932008
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails with:
```
builder for '/nix/store/v8w6bghkc0ygqa1df3ycxiv4hrv6zdzw-ocserv-0.12.5.drv' failed with exit code 2; last 10 log lines:
  worker-privs.c:99:2: note: in expansion of macro 'ADD_SYSCALL'
    ADD_SYSCALL(ppoll, 0);
    ^~~~~~~~~~~
  make[3]: *** [Makefile:1732: worker-privs.o] Error 1
  make[3]: Leaving directory '/build/source/src'
  make[2]: *** [Makefile:1261: all] Error 2
  make[2]: Leaving directory '/build/source/src'
  make[1]: *** [Makefile:1042: all-recursive] Error 1
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:975: all] Error 2
cannot build derivation '/nix/store/wl2xc0c9ni8d3hhnbd10bnpx818fi63v-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 3 copied (0.7 MiB), 0.2 MiB DL]
error: build of '/nix/store/wl2xc0c9ni8d3hhnbd10bnpx818fi63v-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72595
1 package failed to build:
ocserv
```
