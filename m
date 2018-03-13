From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: 2017.11 -> 2018.03, cross fixes, Rock64 support
Date: Tue, 13 Mar 2018 17:46:59 +0000
Message-ID: <36232.c372756533@nixpkgs.nixlore.dev>
In-Reply-To: <36232@nixpkgs.nixlore.dev>
References: <36232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36232#issuecomment-372756533
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get the tools to cross compile using `sandbox_defconfig` (native builds work). It is unable to find an openssl header:
```
In file included from tools/default_image.c:20:0:
include/image.h:1058:12: fatal error: openssl/evp.h: No such file or directory
```

I looked into the problem with `allnoconfig`. It seems like the build system is not setting values for certain hex and int config options without default values (or with conditional default values that are not enabled). This is not new behavior (it happens in 2018.01 with `allyesconfig`), but recently `CONFIG_SYS_TEXT_BASE` was changed (see https://github.com/u-boot/u-boot/commit/278b90ce786f73faf29aa522d5d101e1da006378) so that it triggers this issue with `allnoconfig`. I have worked around this by manually giving this option an arbitrary value. This makes native and cross builds of ubootTools work. We could also look into trying to fix this upstream.
