From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 15:49:37 +0000
Message-ID: <64319.rc524369428@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc523931538@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc523931538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524369428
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

Aha, I think I confirmed it. When I pass the C++ headers that ship with GCC instead, then it works without any `-l` line. Thanks!

I guess the next question is, *should* I link against `libc++` instead? It seems weird to have everything be LLVM except the C++ lib. But when I tried to switch to `libcxxStdenv` I got linker errors when building Cling. Is one or the other preferred?
