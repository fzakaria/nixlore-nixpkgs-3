From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 15:48:41 +0000
Message-ID: <596488.c7591685578@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7591685578
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210154841.NMFPh5QkOnIAk-ZEtLcmZzrr3sMgMrypsguHU4JDoIQ@z>

> I'm unable to build the package on my end if the CRT stuff is dropped.

Huh. That’s strange. I’m doing my testing on staging. Master is still on LLVM 21 while staging is on LLVM 23. I’m currently testing with LLVM 21, but it’s going to take some time to build.

* * *

I’m running into a different issue. I think my previous test may have been using 2611.1. When I test against 2612, I get the following error, which is the illegal instruction exception code:

```
0024:err:seh:NtRaiseException Unhandled exception code c000001d flags 0 addr 0x6f45747ecd14
```

I’m also able to reproduce this error using TweakPNG from https://entropymine.com/jason/tweakpng/.
