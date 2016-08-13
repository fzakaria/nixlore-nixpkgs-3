From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 13 Aug 2016 13:30:28 +0000
Message-ID: <12895.c239620991@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239620991
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building locally, I get almost through the entire build but fail on broadcom-sta:

```
make[1]: Entering directory '/nix/store/k2m9959g1hhph2ymn9zxxh9hwz96s04x-linux-4.7-dev/lib/modules/4.7.0/build'
arch/x86/Makefile:133: stack-protector enabled but compiler support broken
/nix/store/k2m9959g1hhph2ymn9zxxh9hwz96s04x-linux-4.7-dev/lib/modules/4.7.0/source/Makefile:670: Cannot use CONFIG_CC_STACKPROTECTOR_REGULAR: -fstack-protector not supported by compiler
CFG80211 API is prefered for this kernel version
Using CFG80211 API
  LD      /tmp/nix-build-broadcom-sta-6.30.223.271-4.7.drv-0/broadcom-sta/built-in.o
  CC [M]  /tmp/nix-build-broadcom-sta-6.30.223.271-4.7.drv-0/broadcom-sta/src/shared/linux_osl.o
/tmp/nix-build-broadcom-sta-6.30.223.271-4.7.drv-0/broadcom-sta/src/shared/linux_osl.c:1:0: error: code model kernel does not support PIC mode
```

Found this at https://bugs.launchpad.net/ubuntu/+source/bcmwl/+bug/1578455 :

```
Note that this bug is not specific to the broadcom code. It affects _all_ kernel module builds, and is caused by a recent change in gcc-5 (which makes -fPIE default).

The solution should therefore probably be implemented more generically than just in these packages: possible in dkms or in the kernel headers.

```
