From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 30 Jan 2019 16:36:28 +0000
Message-ID: <42838.c459013543@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-459013543
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your error is caused by building it on x86; `odroidxu4_defconfig` only works on ARM. You should be able to cross compile it with `nix build -f channel:nixos-unstable pkgsCross.armv7l-hf-multiplatform.linux_hardkernel_4_14`.

My error is:
```
<3>  CC [M]  drivers/gator/gator_events_mali_midgard.o
<3>../drivers/gator/gator_events_mali_midgard.c:25:10: fatal error: linux/mali_linux_trace.h: No such file or directory
<3> #include "linux/mali_linux_trace.h"
<3>          ^~~~~~~~~~~~~~~~~~~~~~~~~~
<3>compilation terminated.
<3>make[4]: *** [../scripts/Makefile.build:326: drivers/gator/gator_events_mali_midgard.o] Error 1
<3>make[3]: *** [../scripts/Makefile.build:585: drivers/gator] Error 2
<3>make[2]: *** [/build/source/Makefile:1044: drivers] Error 2
<3>make[2]: *** Waiting for unfinished jobs....
```
This error was fixed in 5ac73349506894059871d94b7418e411c812f717 by adding `GATOR n` to `extraConfig`, so the return of this error implies that `extraConfig` is no longer being applied.
