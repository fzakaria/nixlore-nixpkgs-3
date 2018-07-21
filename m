From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "btrfs balance" results in "kernel BUG at ../arch/arm64/kernel/fpsimd.c:1117!"
Date: Sat, 21 Jul 2018 07:02:16 +0000
Message-ID: <43808.c406776107@nixpkgs.nixlore.dev>
In-Reply-To: <43808@nixpkgs.nixlore.dev>
References: <43808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43808#issuecomment-406776107
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's an aarch64-only problem due to calling hardware-accelerated crypto functions in some context where it's not permitted.

I'd mail the ARM list (see below) with a title like `BUG_ON(!may_use_simd()); hit in kernel_neon_begin(); on 4.17.5`:
````
ARM64 PORT (AARCH64 ARCHITECTURE)
M:	Catalin Marinas <catalin.marinas@arm.com>
M:	Will Deacon <will.deacon@arm.com>
L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
````

Also could be worth to try if the same issue happens without btrfs in the loop.
