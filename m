From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 03:09:01 +0000
Message-ID: <64319.rc524856212@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc523931538@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc523931538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524856212
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/flags.nix b/pkgs/development/interpreters/cling/flags.nix
> @@ -0,0 +1,28 @@
> [...]
> +  "-nostdinc++"
> +  "-I" "${cling}/include"
> +  "-I" "${glibc.dev}/include"
> +  "-I" "${llvmPackages_5.libcxx}/include/c++/v1"
> +  "-I" "${cling}/lib/clang/5.0.2/include"
> +  "-L" "${cling}/lib"
> +  "-L" "${llvmPackages_5.libcxx}/lib"
> +  "-l" "${llvmPackages_5.libcxx}/lib/libc++.so"

AFAIK Nix doesn't have a default stdlib--you can build different packages against different ones if you wish. (Although there seems to be a *preference* for libstdc++, since `stdenv` and `clangStdenv` both link against it.)

I think we want this packaged Cling to be as general-purpose as possible. If users want to work on C++ targeted at GCC vs. LLVM then the chosen stdlib could matter, right? I'm wondering if it would make sense to make this configurable, so users could choose either the "GCC flavor" or "LLVM flavor" to build. What do you think @veprbl ?
