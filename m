From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Fix cross-compilation
Date: Sat, 09 Nov 2019 15:56:18 +0000
Message-ID: <73088.c552112499@nixpkgs.nixlore.dev>
In-Reply-To: <73088@nixpkgs.nixlore.dev>
References: <73088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73088#issuecomment-552112499
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very sorry about breaking cross-compilation, how do you recommend I avoid that in the future?

It happens, and it will happen. I don't think we have the tooling, and especially, the required metadata to know. Don't beat yourself up too much :).

> I'll be more careful about patches that don't seem to matter, but how should one actually test cross-compilation? For which host-target combinations? (Any combination is better than none?)

I may be wrong, and definitely am biased, but I would assume armv7l and/or aarch64 from an x86_64 host is sufficient, unless noted (how?) otherwise. There's also the greater issue of building for musl, rather than gnu, which I now realize I don't really know about.
