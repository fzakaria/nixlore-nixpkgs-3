From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 11:19:39 +0000
Message-ID: <50835.c440238536@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440238536
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cross-compiled go compiler suffers from the same problem:
I am sure I am doing something wrong here, because `pkgsCross.aarch64-multiplatform.go` should be recompiled, which is not the case.

```
$ nix build -f . pkgsCross.aarch64-multiplatform.go
$ file result/bin/go
result/bin/go: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/lib/ld-linux-x86-64.so.2, Go BuildID=B8MPHHZr1IjESQ9jB6zl/lBn5JzDSrtK-Kv4loKzd/JkGv4jGuGPTYbDMg5KFz/7aA2Xi27f1dcZ7gQ-5o6, not stripped
$ file result/bin/linux_arm64/go: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/0c1clf8rl63b3l4sqqr1mpp29902m57c-glibc-2.27-aarch64-unknown-linux-gnu/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, Go BuildID=zkqGWKgg2M2Tt5Mu5Vre/9UyciPL-IZ3lNrDRWPNF/7BE9ligsR-UWT7k_mGCY/SyupUR6i2UyzuB1t250K, not stripped
```

@Ericson2314 I am pretty sure there is an easy fix to distinguish between a go compiler
that can run on my `buildPlatform` and a go compiler that run on the `targetPlatform`. The last one would have an additional install step that moves: `result/bin/$GOOS_$GOARCH/*` to `result/bin/`
