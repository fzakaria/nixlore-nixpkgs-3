From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 16:17:25 +0000
Message-ID: <596488.c7417182804@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7417182804
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204161725.15tfL5hA9MUioXQIbuV5lJxNHD1A9UPcjyd9atykjpQ@z>


> DXMT was packaged already, but it was dropped when x86_64-darwin support was dropped. Pinging @Feyorsh.

My DXMT 0.81 derivation is based on #519111. I brought it up since, with #597544, the PE side could move to pkgsCross.mingw-ucrt-{arm64ec,i686-llvm} and drop llvm-mingw, also with ARM64EC now in Nixpkgs, those targets could be upstreamed. The differences are:

#519111 builds the PE side with pkgsCross.mingwW64 (GCC), so it produces x86_64 DLLs only, because GCC cannot target ARM64EC. Now we can build ARM64EC, x86_64 and i386 from DXMT's meson cross files (currently with llvm-mingw);

#519111 compiles the Metal shaders with metal and metallib from darwin.xcode, which is a requireFile. Another attempt was to compile .metal to .air just through the OS's Metal compiler service, but that step requires sandbox = false, so regardless of which ways, shader compilation remains quite "meh".

Another diff is that the dropped commit targets aarch64-darwin and builds the airconv and winemetal Unix side against LLVM 15 for each Mac architecture, so @Feyorsh can take a look at that

> My testing was done with LLVM 23 since I’m also checking for (and fixing) breakage due to the upgrade. Hopefully, #562683 is merged soon.

On LLVM, #596152 still builds Wine's PE side with llvm-mingw 20260421, whose clang predates llvm/llvm-project#208453. That means x64 programs will keep failing to load secur32.dll on that Wine until it's built with the Nixpkgs cross toolchain on LLVM 23 or later, and #562683 will make LLVM 23 the default.

Anyways, I'll also see if I could get the DLLs working on Linux once the other PRs are merged
