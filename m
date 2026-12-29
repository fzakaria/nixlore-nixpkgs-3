From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 12:01:45 +0000
Message-ID: <596488.c8184788422@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8184788422
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229120145.X01BdEOfL-5_WKIx3v4JNOeWq8HPF9t0rMDQJktTbHk@z>

> LLVM 23 is now the default on master, and #598316 is merged. Is there anything else preventing this from moving forward? (The UCRT change could be kept, but it would be nice to drop if it since it’s apparently not required.) 

@reckenrode https://github.com/FEX-Emu/FEX/pull/6230 is merged but isn't in 2612.1, so it should land in 2701. I'd rather wait for that release than carry the patch in our derivation.



> I'm also not sure how to feel about the package having two totally different definitions depending on the platform (the real derivation on Windows platforms vs a recursive symlinkJoin of itself on other platforms cross compiled for Windows). [(comment-8169535531)](https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8169535531)

@andre4ik3 Thanks, I've checked your [fork](https://github.com/andre4ik3/nixpkgs/commit/3c2ae7e85b0c2a6df3339f89665e81cbfee49ab9), but it also splits the inputs, CMake flags, ninja target and `preConfigure` per platform.

~~The reason for a separate `fex-dlls` package is that the programs listed in the [FEX wiki](https://wiki.fex-emu.com/index.php/Development:Setting_up_FEX), such as `FEXInterpreter`, `FEXConfig` and `FEXBash`, are Linux-only and [aren't built for MinGW](https://github.com/FEX-Emu/FEX/blob/FEX-2612.1/Source/Tools/CMakeLists.txt#L3), while Wine only needs `libwow64fex.dll` and `libarm64ecfex.dll`. I fear that putting both in one package would just pollute the `fex` derivation with conditionals.~~ (Edit: no longer relevant in the latest push)
