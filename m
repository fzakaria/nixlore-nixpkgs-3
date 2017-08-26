From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Sat, 26 Aug 2017 10:54:57 +0000
Message-ID: <27209.rc135386882@nixpkgs.nixlore.dev>
In-Reply-To: <27209.rc134227477@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.rc134227477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r135386882
X-GitHub-Login: vcunat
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

Why not propagate inputs from .dev instead?  EDIT: it's the standard way in other packages, due to stdenv using `{!outputDev}/nix-support/*`.
