From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 13:08:24 +0000
Message-ID: <27209.rc134227477@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.be90e9aa3110@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.be90e9aa3110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134227477
X-GitHub-Login: dezgeg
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

That's a lot of outputs. Does e.g. the `libexec` one actually save any disk space in practice? E.g. if you have a case:

````
/nix/store/...-foo-bin/bin/foo
````
that refers to:
````
/nix/store/...-foo-libexec/libexec/foo-helper
````
then splitting the `libexec` output only helps in the case someone needs only `libexec` but not `bin` (which sounds quite rare to me).
