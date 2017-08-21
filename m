From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 15:16:11 +0000
Message-ID: <27209.rc134258542@nixpkgs.nixlore.dev>
In-Reply-To: <27209.rc134227477@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.rc134227477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134258542
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -177,7 +197,15 @@ assert allPkgconfigDepends != [] -> pkgconfig != null;
> [...]
>  
> -  outputs = if (args ? outputs) then args.outputs else ([ "out" ] ++ (optional enableSeparateDataOutput "data") ++ (optional enableSeparateDocOutput "doc"));
> +  outputs = if (args ? outputs) then args.outputs else
> +    ( [ "out" ]
> +    ++ (optional enableSeparateDataOutput "data")
> +    ++ (optional enableSeparateDocOutput "doc")
> +    ++ (optional enableSeparateBinOutput "bin")
> +    ++ (optional enableSeparateBinOutput "libexec")

Main reason for splitting out `libexec` was to get it out of `out` such that any references to the binaries in `libexec` from other outputs would not create `someOutput -> libexec (out) -> someOutput (propagated inputs list)`.

On the other hand, I don't see a real downside to not splitting out what we can. Still, if you know a good way to avoid libexec-related cycles and have it live in `out`, I don't care strongly about this split myself.
