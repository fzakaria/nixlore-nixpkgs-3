From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Tue, 28 Aug 2018 14:06:14 +0000
Message-ID: <45708.c416597433@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-416597433
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this causes Nix to fail to build:

```
error: build of '/nix/store/hnp4sq1fbcjpjrbdczbpy90nj77l3f65-nix-2.0.4.drv' on 'ssh://wdietz2@presto' failed: builder for '/nix/store/hnp4sq1fbcjpjrbdczbpy90nj77l3f65-nix-2.0.4.drv' failed with exit code 2
builder for '/nix/store/hnp4sq1fbcjpjrbdczbpy90nj77l3f65-nix-2.0.4.drv' failed with exit code 1; last 10 log lines:
    LD     src/nix-collect-garbage/nix-collect-garbage
    LD     src/nix-copy-closure/nix-copy-closure
    LD     src/buildenv/buildenv
    LD     src/nix-channel/nix-channel
    LD     src/build-remote/build-remote
  src/libexpr/eval.o: In function `operator new(unsigned long, GCPlacement, void (*)(void*, void*), void*)':
  /nix/store/1wnijhd418zpapz24bnw1xy000k2bkqp-boehm-gc-7.6.8-dev/include/gc/gc_cpp.h:523: undefined reference to `GC_throw_bad_alloc()'
  collect2: error: ld returned 1 exit status
  make: *** [mk/lib.mk:104: src/libexpr/libnixexpr.so] Error 1
  builder for '/nix/store/hnp4sq1fbcjpjrbdczbpy90nj77l3f65-nix-2.0.4.drv' failed with exit code 2
```

Haven't investigated.
