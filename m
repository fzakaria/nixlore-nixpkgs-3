From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How should we build packages with clang and OpenMP?
Date: Sun, 05 Jul 2020 11:03:12 +0000
Message-ID: <79818.c653874132@nixpkgs.nixlore.dev>
In-Reply-To: <79818@nixpkgs.nixlore.dev>
References: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818#issuecomment-653874132
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some packages just use `lib.optional stdenv.cc.isClang llvmPackages.openmp`, ignoring the the fact that the `openmp` version is tied to a specific LLVM release.
> 
> This might result in the package being built with e.g. `llvmPackages_9` but using `llvmPackages_7.openmp`; I suspect that's wrong and might be buggy.
> 
> Examples:
> 
>     * `darktable`: https://github.com/NixOS/nixpkgs/blob/6a9ba2f5f483028f5a111862765b8bb9b8a2ed00/pkgs/applications/graphics/darktable/default.nix#L28
>        ([db60032](https://github.com/NixOS/nixpkgs/commit/db60032141518698f653f3057e2b8247dce97551)) -- CC @hamishmack
> 

I can confirm that indeed, at least in the case of `darktable`, it is buggy : OpenMP does not seem to be functional.
