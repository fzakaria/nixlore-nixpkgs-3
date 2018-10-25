From: "albertov" <albertov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 25 Oct 2018 09:32:45 +0000
Message-ID: <43795.c432982104@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-432982104
X-GitHub-Login: albertov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to build a GHC version for system `armv7l-linux` with Musl to generate static Haskell executables on that platform (through QEMU) but hitting a strange issue with `ld.gold` as it refuses to work with Musl (works fine in Alpine though).

This prevents building GHC for armv7l since  GHC needs `ld.gold`on that platform due to https://sourceware.org/bugzilla/show_bug.cgi?id=16177. The problem also occurs in `x86_64` which is not a blocker but prevents `ld.gold` to be used to improve linking time.

I've created a ticket for this issue here but cross-posting it here since it is related and hopefully catches more eye balls: #49071 

Has anyone seen this problem before? Any idea what could be causing it or how to debug it? The linker does not emit any useful error message.
