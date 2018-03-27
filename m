From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Tue, 27 Mar 2018 09:08:01 +0000
Message-ID: <37890.rc177355903@nixpkgs.nixlore.dev>
In-Reply-To: <37890.rc177245342@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev> <37890.rc177245342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#discussion_r177355903
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cquery/default.nix b/pkgs/development/tools/misc/cquery/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postFixup = ''
> +    # We need to tell cquery where to find the standard library headers.
> +
> +    args="\"-isystem\", \"${if (stdenv.hostPlatform.libc == "glibc") then stdenv.cc.libc.dev else stdenv.cc.libc}/include\""
> +    args+=", \"-isystem\", \"${llvmPackages.libcxx}/include/c++/v1\""
> +
> +    wrapProgram $out/bin/cquery \
> +      --add-flags "'"'--init={"extraClangArguments": ['"''${args}"']}'"'"

The point is that on nix `compile_command.json` is not enough to find all includes.
To give you an example. If you install `zlib1g-dev` on ubuntu it will be installed into `/usr/include`.
gcc/libclang will search there for includes and find it during compilation.
If you do `nix-shell -p zlib` in a project, cc-wrapper from `nixpkgs` will add `-isystem /nix/store/spxwrxnsf28sq5gdp42xvqac7psvlqya-zlib-1.2.11-dev/include -isystem /nix/store/spxwrxnsf28sq5gdp42xvqac7psvlqya-zlib-1.2.11-dev/include` to `$NIX_CFLAGS_COMPILE` and the compiler wrapper around gcc/clang will pick the same variable up.
In both versions the build system don't need to explicitly pass an include argument and they don't do that. So if `cquery` does not replicate the same behaviour it will be not very useful except for basic c/c++ project depending on the standard library. Platform specific behavior is fine here. That's the point of packaging.
