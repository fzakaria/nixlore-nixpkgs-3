From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang wrapper depends unnecessarily on gcc
Date: Wed, 08 Oct 2014 06:21:50 +0000
Message-ID: <4411.c58315478@nixpkgs.nixlore.dev>
In-Reply-To: <4411@nixpkgs.nixlore.dev>
References: <4411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4411#issuecomment-58315478
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context from #llvm on oftc:
```
<copumpkin> hi! just curious, but why does clang (seem to) need the gcc toolchain to support c++?
<nicholas> clang is a c++ compiler, only. so too is gcc, but people often mistake gas (the assembler) ld (the linker) libgcc (runtime support library) and libstdc++ (c++ library implementation) for being part of gcc
<nicholas> clang does have its own assembler built in, the linker is lld.llvm.org, the runtime support library could be libgcc or compiler-rt.llvm.org, the c++ library could be libstdc++ or libcxx.llvm.org
<copumpkin> ah, mostly just talking about step 7 of http://clang.llvm.org/get_started.html
<copumpkin> the --with-gcc-toolchain
<nicholas> to tell it where the libstdc++ is installed
<nicholas> it depends how your system is packaged, you will likely be fine without that flag
<copumpkin> ah, okay
<nicholas> we look in /usr/include/c++ and grab the most recent version there, by default
<copumpkin> so if I use http://libcxx.llvm.org/ instead, it's quite fine
<nicholas> yep!
```
