From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Misc cross fixes
Date: Mon, 01 Oct 2018 21:31:49 +0000
Message-ID: <47626.rc221763590@nixpkgs.nixlore.dev>
In-Reply-To: <47626.rc221754574@nixpkgs.nixlore.dev>
References: <47626@nixpkgs.nixlore.dev> <47626.rc221754574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47626#discussion_r221763590
X-GitHub-Login: matthewbauer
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

Ok makes sense. It's surprising that the prebuilt tools would not work though? At least they shouldn't break stuff. Since this is probably needed everywhere, is there a way to set this globally for all prebuilt android?
