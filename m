From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-modules/generic-builder: move logic to higher scope
Date: Tue, 28 Jul 2026 20:47:31 +0000
Message-ID: <546701.rc3669065284@nixpkgs.nixlore.dev>
In-Reply-To: <546701.patch.1bb2cd181d8a@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev> <546701.patch.1bb2cd181d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701#discussion_r3669065284
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728204731.ao_PPqTKYzmIaHTQLaXk7AiV7oDGdpWQ5d34A45yGSQ@z>

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -209,10 +209,38 @@ let
> [...]
> +
> +  enableExternalInterpreterDefault =
> +    isCross && crossSupport.canProxyTH && crossSupport.needsExternalInterpreterSetup;
>  in
>  {
>    pname,
> -  dontStrip ? stdenv.hostPlatform.isGhcjs,
> +  dontStrip ? dontStripDefault,

I get it, but I'm not a big fan of moving the default values into the outer scope. This makes the code much harder to parse for me.
