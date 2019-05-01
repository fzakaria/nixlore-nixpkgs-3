From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_7: 7.0.1 -> 7.1.0
Date: Wed, 01 May 2019 23:57:47 +0000
Message-ID: <60068.c488504962@nixpkgs.nixlore.dev>
In-Reply-To: <60068@nixpkgs.nixlore.dev>
References: <60068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60068#issuecomment-488504962
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're seeing this failure on aarch64:
> 
> https://hydra.nixos.org/job/nixpkgs/staging-next/llvm_7.aarch64-linux

Well that's no good, sorry!

Thoughts so far:

* If needed, we can disable llvm-exegesis / don't provide `libpfm`: neat utility but compared to having a working clang/libLLVM is by comparison unimportant.
* It's strange this started happening with the update? The only change, AFAICT, we weren't already using is the new minor version number (and propagating it through the code).  Take a look: https://github.com/llvm/llvm-project/compare/llvmorg-7.0.1..llvmorg-7.1.0 .
* Our aarch64 builder has an awesome number of cores, which sometimes causes problems we don't see elsewhere.  I don't see that being the cause here, though...

Oh, that's right-- this has happened before and disappeared, apparently?

https://github.com/NixOS/nixpkgs/issues/56245

Dunno, but thanks for the ping!
