From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Fri, 14 Dec 2018 10:58:28 +0000
Message-ID: <51960.rc241716984@nixpkgs.nixlore.dev>
In-Reply-To: <51960.rc241564842@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.rc241564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r241716984
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi.nix b/pkgs/development/compilers/llvm/5/libc++abi.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation {
>      ''
>      else ''
>        install -d -m 755 $out/include $out/lib
> +      install -m 644 lib/libc++abi.a $out/lib

I modeled this on `libstdc++`, which just bundles both static and non-static outputs into the gcc derivation.

The static library is pretty small and we were building it anyway and throwing it away.  This is meant as a tiny patch that just allows us to build static libraries with `libcxxStdenv`, which was previously broken.  I tried not to make any architectural decisions :)
