From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Tue, 17 Nov 2020 04:48:01 +0000
Message-ID: <64319.rc524882080@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc523931538@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc523931538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524882080
X-GitHub-Login: veprbl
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

I think we should just build cling with the `stdenv` so that it stays compatible with the rest of the package set. I don't yet see how `llvmPackages_5.libcxx` fits into the picture.
