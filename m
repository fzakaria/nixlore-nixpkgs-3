From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] polar-bookshelf: init at 1.0.11
Date: Sun, 21 Oct 2018 22:14:59 +0000
Message-ID: <48610.rc226880555@nixpkgs.nixlore.dev>
In-Reply-To: <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev> <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610#discussion_r226880555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  preFixup = ''
> +    for lib in $out/lib/*.so; do
> +      patchelf --set-rpath "$out/lib:${libPath}" $lib
> +    done
> +
> +    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
> +             --set-rpath "$out/lib:${libPath}" \
> +             $out/bin/polar-bookshelf

Can you check if you can use `autoPatchelfHook` here? It is an automatic variant of patchelf and is a bit easier to maintain and has better checks if something is missing.
