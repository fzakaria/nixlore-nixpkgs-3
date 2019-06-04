From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: 1.7.1 -> 1.7.2
Date: Tue, 04 Jun 2019 18:43:18 +0000
Message-ID: <62562.r245631453@nixpkgs.nixlore.dev>
In-Reply-To: <62562@nixpkgs.nixlore.dev>
References: <62562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62562#pullrequestreview-245631453
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error during building:

```
builder for '/nix/store/f8rp1b7rhxnhyd4pgadmsyizyf98dx8b-ntopng-2.0.drv' failed with exit code 2; last 10 log lines:
  In file included from /nix/store/wjwphc9c4wivc9vaqcxw8kpwpc83rn77-libpcap-1.9.0/include/pcap.h:43:0,
                   from /build/ntopng-2.0/include/ntop_includes.h:93,
                   from src/HTTPserver.cpp:22:
  /nix/store/wjwphc9c4wivc9vaqcxw8kpwpc83rn77-libpcap-1.9.0/include/pcap/pcap.h:958:0: note: this is the location of the previous definition
     #define INVALID_SOCKET -1
   
  src/../third-party/mongoose/mongoose.c:270:13: error: multiple types in one declaration
   typedef int SOCKET;
               ^
  make: *** [Makefile:127: src/HTTPserver.o] Error 1
cannot build derivation '/nix/store/3w72k4l16cjz1yhxajb5xbxdxq0diilk-env.drv': 1 dependencies couldn't be built
[7 built (1 failed), 84 copied (191.0 MiB), 80.6 MiB DL]
error: build of '/nix/store/3w72k4l16cjz1yhxajb5xbxdxq0diilk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/62562
1 package are marked as broken and were skipped:
facette

1 package failed to build:
ntopng
```
