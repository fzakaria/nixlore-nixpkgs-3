From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 12:40:37 +0000
Message-ID: <27209.rc134221773@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.be90e9aa3110@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.be90e9aa3110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r134221773
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -177,7 +197,15 @@ assert allPkgconfigDepends != [] -> pkgconfig != null;
>  stdenv.mkDerivation ({
>    name = "${pname}-${version}";
>  
> -  outputs = if (args ? outputs) then args.outputs else ([ "out" ] ++ (optional enableSeparateDataOutput "data") ++ (optional enableSeparateDocOutput "doc"));
> +  outputs = if (args ? outputs) then args.outputs else
> +    ( [ "out" ]

Note that in rest of nixpkgs, if there is a `bin` output, it's always the first. This convention should be followed here (unless there's a really good reason not to).

That way people who write e.g. `${git-annex}/bin/git-annex` in their scripts won't have their scripts broken.
