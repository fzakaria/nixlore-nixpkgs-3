From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:42:54 +0000
Message-ID: <7214.c90116801@nixpkgs.nixlore.dev>
In-Reply-To: <7214@nixpkgs.nixlore.dev>
References: <7214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7214#issuecomment-90116801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://wiki.debian.org/Hardening#DEB_BUILD_HARDENING_PIE_.28gcc.2Fg.2B-.2B-_-fPIE_-pie.29

**-fPIE -pie**

```
Doesn't work on hppa and m68k (disabled for these archs by default in hardening-wrapper 1.6)
Doesn't work on some assembler, due to lack of registers. e.g.:

vf_decimate.c:26: error: can't find a register in class 'BREG' while reloading 'asm'
```

**ld -z relro**

```
    Unimplemented on ia64 (ld silently ignores the option). 
```

**ld -z now**
seems to be OK

**Canaries (-fstack-protector)**

```
Not supported on ia64 and alpha. (disabled for these archs by default in hardening-wrapper 1.8)

warning: -fstack-protector not supported for this target
Not supported on mips and hppa. (disabled for these archs by default in hardening-wrapper 1.10)

warning: -fstack-protector not supported for this target
```

**-D_FORTIFY_SOURCE=2**

```
    Code compiled with -Werror and using memcpy/strcpy with qualifier overrides will fail with FORTIFY enabled. See https://launchpad.net/bugs/217481 
```
