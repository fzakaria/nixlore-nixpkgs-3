From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [ghc] fix dylib load command limits
Date: Mon, 21 May 2018 11:32:30 +0000
Message-ID: <40877.c390629087@nixpkgs.nixlore.dev>
In-Reply-To: <40877@nixpkgs.nixlore.dev>
References: <40877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40877#issuecomment-390629087
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Ericson2314 @matthewbauer 

We can probably just drop the linker hack with this, and reenable #37750 (e.g. revert 970f2b5063ba59aed2583a9741e79658a92d7656) as well.

I'm positive the patch is good for 8.0, and I think for 8.2 as well, for 8.4 we might need to drop the OSiOS. Also 8.4 has logic for `-dead_strip`, so we could potentially drop that line as well.

In general there is an issue though with using `-dead_strip` when using the LLVM backend. Should
we conditionalize it on the LLVM backend, or just drop OSiOS and `-dead_strip` outright?
