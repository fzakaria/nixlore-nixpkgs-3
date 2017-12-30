From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Sat, 30 Dec 2017 14:56:54 +0000
Message-ID: <33127.c354550310@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354550310
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This flag doesn't seem to exist before LLVM 4, not sure if that's a deal-breaker for upstream LDC or not (your thread seems to be using LLVM 5 so hopefully not).

> LDC supports LLVM 3.7 and up afaik so I guess that's not a viable solution.

Yep, we can't currently use that flag then, unfortunately. However, it seems like there should be a better way to implement the JIT runtime linker flag lookup, or it should have a manual override at the very least – if someone can come up with a generic fix, we'll gladly merge it.
