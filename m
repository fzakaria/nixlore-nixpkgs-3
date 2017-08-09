From: "dcci" <dcci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider lld as linker on ELF (Linux)
Date: Wed, 09 Aug 2017 06:31:14 +0000
Message-ID: <27951.c321165769@nixpkgs.nixlore.dev>
In-Reply-To: <27951@nixpkgs.nixlore.dev>
References: <27951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27951#issuecomment-321165769
X-GitHub-Login: dcci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar  I don't think it's a dupe.
@copumpkin I'm afraid having `lld` for Mach-O is still a pipe dream as that bit of the linker is quite unmaintained (last I tried, ~ 1 month ago, lld on Mach-O wasn't even able to self-host with a recent'(ish) OS/toolchain [El Capitan]).

Assuming there's  consensus to go forward, I'd love to discuss next steps.
I'm not a NixOS dev, but given I use it on my main workstation these days (and I love it :)) I thought I could help a bit on this side. What's the best way to do this work incrementally?
I'm very willing to debug any mislinks/crashes etc..

Something else I'd like to add.
lld/ELF is quite unique as it has LTO support built-in (differently from `ld.gold` and `ld.bfd` which need a plugin to work). As LLVM developer I found out this being a killer feature as you just need to pass `-flto` to `clang` and lld can read LLVM bitcode files and call the mover/optimizer transparently.
This has the great advantage that, if NixOS decides to support LTO at some point in the future, enabling it it's just a matter of passing a flag to clang (well, two, if you consider `-fuse-ld=lld`) instead of building an extra shared library and making sure the plugin bits are passed down to the linker (which may be not particularly pleasant in more complex build systems).
