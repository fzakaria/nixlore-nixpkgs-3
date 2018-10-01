From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Misc cross fixes
Date: Mon, 01 Oct 2018 21:01:47 +0000
Message-ID: <47626.rc221755557@nixpkgs.nixlore.dev>
In-Reply-To: <47626.rc221754574@nixpkgs.nixlore.dev>
References: <47626@nixpkgs.nixlore.dev> <47626.rc221754574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47626#discussion_r221755557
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

I think it's simpler/stupider than that: a problem from using prebuilt tools. I think if we used the prebuilt tools for `gccCrossStageStatic` and then built our own stage final GCC it would work fine.
