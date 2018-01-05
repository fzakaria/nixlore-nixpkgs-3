From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.0 -> 0.8.5
Date: Fri, 05 Jan 2018 23:28:23 +0000
Message-ID: <33490.c355693195@nixpkgs.nixlore.dev>
In-Reply-To: <33490@nixpkgs.nixlore.dev>
References: <33490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33490#issuecomment-355693195
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc kind of: according to the upstream author, default optimizations are "-msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only"

For arm, he suggests: "-mcpu=cortex-a7 -mthumb -mfpu=neon-vfpv4 -mfloat-abi=hard -mvectorize-with-neon-quad -funsafe-loop-optimizations -funsafe-math-optimizations"

He also mentions: "but if this is ARM, I'm pretty sure it won't run x-run free without optimizations, some kind of compile-time vectorization is needed"

Not sure how to proceed.

One option is to do:
```
  makeFlags = ''
    OPTIMIZATIONS=-O3
  '';
```
