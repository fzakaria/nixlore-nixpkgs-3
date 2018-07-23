From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Mon, 23 Jul 2018 10:16:18 +0000
Message-ID: <32629.rc204349869@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r204349869
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -222,7 +253,15 @@ assert allPkgconfigDepends != [] -> pkgconfig != null;
>  stdenv.mkDerivation ({
>    name = "${pname}-${version}";
>  
> -  outputs = [ "out" ] ++ (optional enableSeparateDataOutput "data") ++ (optional enableSeparateDocOutput "doc");
> +  outputs =

Hmm, no `dev` output? I would expect one to contain all the `.o` and `.hi` files, plus the GHC package `.conf` file.
