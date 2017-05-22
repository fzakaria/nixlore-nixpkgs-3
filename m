From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc should just be another library
Date: Mon, 22 May 2017 23:05:15 +0000
Message-ID: <26004.c303243620@nixpkgs.nixlore.dev>
In-Reply-To: <26004@nixpkgs.nixlore.dev>
References: <26004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26004#issuecomment-303243620
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some knowledge of this from my experience building a [cross-compiler to target Windows](https://github.com/DavidEGrayson/nixcrpkgs/tree/master/mingw-w64) in Nix.  If you can figure out how to build a GCC toolchain just once instead of building it twice, that would be cool, but I'm not sure it's supported by GCC.

When compiling a mingw-w64 cross-compiler, I know libstdc++ needs to see libwinpthreads when it is configuring itself so that it can use that library to implement things like `std::future`.  That makes me believe that more generally, libstdc++ needs to see your libc and other basic system libraries when it is being configured.  Since libstdc++ is a component of GCC and I am not sure if you can compile it on its own, that makes me think you have to get those libraries compiled with some sort of compiler before compiling the final GCC, so you need to build two different GCCs.

It's certainly possible I'm missing something here.  If you want to make libc just be another library, you should make sure you can also have libstdc++ just be another library.
