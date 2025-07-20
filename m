From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Sun, 20 Jul 2025 11:37:09 +0000
Message-ID: <74148.c3094463050@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3094463050
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blenderfreaky Hey so essentially what I have tried is to package the open source intel llvm sycl compiler. Sadly that didn't work but it is still inside my repo for later attempts. What currently works is the dpcpp compiler which is essentially just fixing up a dpkg, and the binary distribution of the open source compiler is also kind of working (that said multiple projects do not work with that yet). Also I have packaged multiple one-api things which are already in nixpkgs but I used newer versions and I frequently also break the intel license because I am changing the binaries via autoPatchElf. In addition I am using nushell (take a look at the mod.nu files) to update the pins. Soo there is still a lot to do before my packages are in a state where they can be upstreamed. If you want I could create a new repository with these packages so that it is a bit easier for you to dive in. Generally feel free to use whatever you like, currently I am sadly a bit occupied so I don't think I will be able to bring these in a good state myself (at least not anytime soon), but if you have any more questions feel free to ask, although I am also not really an expert on this kind of stuff. Regarding the `wrapCCWith` I essentially trialed and errored my way to a kind of working system, maybe if there are any maintainers of other compilers they can tell you more about it, but I found it helpful to take a look at e.g. the rocm llvm compiler and generally at the wrapper source code inside nixpkgs.
