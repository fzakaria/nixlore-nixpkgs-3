From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Mon, 04 May 2020 18:46:46 +0000
Message-ID: <85950.c623638661@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-623638661
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we'd need to do the same.

One advantage of doing it this way is that you can still pass the AFL_CC and AFL_CXX to the compilers.

Will look into doing the same for gcc now.

Do we want to support `gcj` as well? It's a java compiler that's part of the gcc collection, but it has been deprecated according to wikipedia, so I don't think we should support it. I'll ask upstream if they'd like to keep it or what they think.

> It was part of the GNU Compiler Collection for over ten years but as of 2017 it is no longer maintained and will not be part of future releases.

Edit: started discussion about this upstream as well https://github.com/AFLplusplus/AFLplusplus/issues/184#issuecomment-623643454

Edit2: A patch has been applied for `afl-gcc`. `afl-gcc-fast` already picks up the correct `gcc` from the PATH during build time (it's passed as a define), and inspection reveals the path is indeed hardcoded.

I think this makes the whole thing ready for review. I can't seem to test the 32-bit binaries, as I get failures that show that `clang` can't be built for 32-bit systems. Could you check this @risicle? We might need to rebase master against this if it keeps failing. I've tried building it with `nix-shell -I nixpkgs=~/nixpkgs-aflplusplus/ -p pkgsi686Linux.aflplusplus`.
