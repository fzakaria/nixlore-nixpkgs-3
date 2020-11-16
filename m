From: "Axel-Naumann" <Axel-Naumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 16 Nov 2020 16:45:01 +0000
Message-ID: <64319.rc524411553@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc523931538@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc523931538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r524411553
X-GitHub-Login: Axel-Naumann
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

> What makes you think it's linked against libstdc++? Can you tell that from the name mangling?

Yes, else the libc++ symbols would be found in cling. OTOH if you #include gcc libstdc++ headers they will be found; try
```
#include <dlfcn.h>
dlsym(0, "_ZNSi3getEv")
```
If libstdc++.so is statically linked then some C++ stdlib symbols might be missing.

And you should link against whatever is the system default stdlib.
