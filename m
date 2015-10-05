From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Mon, 05 Oct 2015 10:47:12 +0000
Message-ID: <10181.c145493414@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145493414
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm also patching patchelf, busybox to use 64 bit offsets ecc. ecc. However then gcc fails to compile:

```
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/host-ieee128.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/host-ieee64.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/host-ieee32.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/bid2dpd_dpd2bid.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/decimal128.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/decimal64.gcda:Cannot open
profiling:/tmp/nix-build-gcc-4.9.3.drv-0/build/libdecnumber/decimal32.gcda:Cannot open
...
```

Hard problem...
