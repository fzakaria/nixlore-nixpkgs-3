From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] compiler-rt: fix build on armv7l
Date: Sat, 09 May 2020 23:27:51 +0000
Message-ID: <87419.c626249076@nixpkgs.nixlore.dev>
In-Reply-To: <87419@nixpkgs.nixlore.dev>
References: <87419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87419#issuecomment-626249076
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built for `llvmPackages_{5,6,7,8,9,10}.compiler-rt`. For `llvmPackages_{8,10}` I had to set `doCheck = false` in `llvm` due to test failures.


> We probably should consolidate this with `set(X86 i386 i486 i586 i686)` and try to get it accepted upstream.

I'm following the pattern in #85945 with enough changes to make it work. I didn't look deeply into why this is an appropriate fix. Someone else would need to write the cover letter for upstreaming.

Incidentally, has this been tested in the i486 and i586 cases? I only see a definition of `i386_sources` and `i686_sources` in the [CMakeLists.txt](https://github.com/llvm/llvm-project/blob/d32170dbd5b0d54436537b6b75beaf44324e0c28/compiler-rt/lib/builtins/CMakeLists.txt#L313-L314). I wouldn't be surprised if it fails with the same error as in https://github.com/NixOS/nixpkgs/issues/87266#issuecomment-626139605 for i486 and i586
