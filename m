From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator no longer sets LD_PRELOAD. How can it now be disabled for specific commands?
Date: Thu, 18 Jul 2019 06:40:08 +0000
Message-ID: <65000.c512686052@nixpkgs.nixlore.dev>
In-Reply-To: <65000@nixpkgs.nixlore.dev>
References: <65000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65000#issuecomment-512686052
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `LD_PRELOAD` to the libc allocator should still work, does it not?

I guess this comes down to whether we want the allocator to apply as broadly & robustly as possible or make it easy to override ad-hoc ... If users want hardened allocators but also want easy ad-hoc overrides I guess we can revert ld-so.preload to regain that ability, but I hadn't really envisioned this as a feature suitable for interactive systems.

As it stands, it seems to me it's going to be difficult to provide both good ux for interactive systems and good coverage, at least from our end, given the number of bugs in apps & the allocators themselves (unclear to me which is at fault in the cases mentioned above). Ideally, these bugs would be reported  & hopefully fixed.
