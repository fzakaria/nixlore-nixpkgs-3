From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 13:19:42 +0000
Message-ID: <64319.rc526873768@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc526360719@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc526360719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r526873768
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # libclingJupyter.so, so the makeWrapper approach to wrapping the binary doesn't work.
> +  # Thus, if you're packaging a Jupyter kernel, you either need to pass these flags as extra
> +  # args to xcpp (for xeus-cling) or put them in the environment variable CLING_OPTS
> +  # (for jupyter-cling-kernel)
> +  flags = [
> +    "-nostdinc"
> +    "-nostdinc++"
> +    "-I" "${gcc-unwrapped}/include/c++/9.3.0"

Thanks @Axel-Naumann!

I tried adding the compiler in question to Cling's `PATH`, via an argument `--prefix PATH ':' ${stdenv.cc}/bin` to `makeWrapper`. It worked, Cling then picked up the include paths for the compiler.

However, we need to pass `-nostdinc` and `-nostdinc++` for isolation. It's important for Nix packages to have reproducible behavior no matter what else is on the system. If I don't pass these flags on my Ubuntu machine, then Cling also picks up paths under `/usr/*`. 

I think the problem is that `-nostdinc(++)` disables not only the "standard system include paths," but also disables the logic you linked where it queries the compiler for paths. See here: https://github.com/root-project/cling/blob/master/lib/Interpreter/CIFactory.cpp#L273-L296

Maybe Cling could be patched to give more fine-grained control over detecting "system include paths" vs "compiler-queried include paths" ?
