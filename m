From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [linux-hardened] RANDSTRUCT can't be enabled, issues with out of tree modules
Date: Tue, 08 Jan 2019 11:15:26 +0000
Message-ID: <53592.c452262915@nixpkgs.nixlore.dev>
In-Reply-To: <53592@nixpkgs.nixlore.dev>
References: <53592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53592#issuecomment-452262915
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any mitigation strategy that relies on compile-time randomization is weakened/rendered useless by distributing the kernel binaries, even if the seed is not leaked directly, because you can see all the compile-time offsets & so on regardless of how they were determined (randomly or not).  This is not specific to randstruct but affects e.g., KASLR which we also enable in the distro kernel.

It seems to me that allowing the seed to vary between builds is somewhat stronger than using a fixed seed for all builds. A local seed is strongest, obviously, subject to the tradeoffs you've listed.
