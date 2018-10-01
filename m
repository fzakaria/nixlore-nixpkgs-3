From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Misc cross fixes
Date: Mon, 01 Oct 2018 23:19:53 +0000
Message-ID: <47626.rc221786230@nixpkgs.nixlore.dev>
In-Reply-To: <47626.rc221754574@nixpkgs.nixlore.dev>
References: <47626@nixpkgs.nixlore.dev> <47626.rc221754574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47626#discussion_r221786230
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
> @@ -239,4 +239,8 @@ stdenv.mkDerivation rec {
>      inherit (ghc.meta) license platforms;
>    };
>  
> -}
> +} // stdenv.lib.optionalAttrs targetPlatform.useAndroidPrebuilt {
> +  dontStrip = true;

Well I take it back; I actually do remember a strip bug with the wrong strip mangling the binary. My newer setup hook included a largely untested provision to do one or the other strip, but if they 

There is a bunch of `dontStrip` for cross scattered about that i don't think has been systematically investigated.
