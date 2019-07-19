From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Fri, 19 Jul 2019 01:39:08 +0000
Message-ID: <65000.c513055909@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-513055909
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm:

> Setting `LD_PRELOAD` to the libc allocator should still work, does it not?

I thought programs were made to use the libc allocator by there being no other allocator preloaded. Is there a file containing the libc allocator somewhere whose path I can put in `LD_PRELOAD` to test this suggestion?

> [...] I hadn't really envisioned this as a feature suitable for interactive systems.

Ah, I had wondered whether that might be the case. Could this be documented in the description of `environment.memoryAllocator.provider`?

Also, it seems I hadn't tested thoroughly enough regarding the problem with Rust programs I mentioned: it does seem to be a problem caused (or, should I say, revealed) by the hardened allocator in general rather than by the specific method of preloading the hardened allocator, as Rust programs seem to segfault with both methods of preloading Scudo and run fine with the default libc allocator. *(I would suspect that the reason they formerly worked fine is that, until Rust version 1.32, Rust programs used jemalloc rather than the system allocator — I thought I had tested since that change, but I guess not.)*

That Rust programs, which aren't necessarily interactive, are broken would seem to make this relevant even if the hardened allocators are intended only for non-interactive installations of NixOS, but—

> Ideally, these bugs would be reported & hopefully fixed.

—I agree that it would be best to fix the underlying bugs rather than hiding them.
