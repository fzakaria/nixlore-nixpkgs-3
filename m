From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 21:39:39 +0000
Message-ID: <59241.c481877559@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481877559
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I wonder why it's not available in nixpkgs?

As for the error I get, it looks like `xray_fdr_logging.h` is trying to use a type that hasn't been defined yet, and then `xray_fdr_logging.cc` has a block that looks like
```
#if __MACH__
#include <mach/clock.h>
#include <mach/mach.h>
enum clockid_t {
    CLOCK_MONOTONIC = REALTIME_CLOCK,
    CLOCK_REALTIME = REALTIME_CLOCK
};

int clock_gettime(clockid_t clock_id, struct timespec *ts) {
    …
}
#endif
```
Given that this is defined in the `.cc` for `#if __MACH__` that suggests this expected to be defined already on non-Darwin platforms, and therefore not expected to be defined on Darwin, meaning `xray_fdr_logging.h` should fail to compile always. Which means I have no idea why you're not getting this same error.
