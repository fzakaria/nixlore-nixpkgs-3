From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 07:04:37 +0000
Message-ID: <64319.rc523931538@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.01af201b9ed2@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.01af201b9ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r523931538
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

One question here for @Axel-Naumann, if you wouldn't mind. Do you happen to know why this line seems to be necessary? I'm trying a simple example where I type `#include <iostream>` and then `std::cout << "HI";`. If I remove the `-l` line here, I get an error about the shared library not being present. I would have expected Cling to auto-load the C++ standard library, am I missing something? Thanks!
