From: "gesturbjarkason" <gesturbjarkason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avrgcc: rename to avrgcc-unwrapped; add wrappers
Date: Fri, 12 Oct 2018 18:45:01 +0000
Message-ID: <48278.rc224881940@nixpkgs.nixlore.dev>
In-Reply-To: <48278.patch.14b10e958255@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev> <48278.patch.14b10e958255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278#discussion_r224881940
X-GitHub-Login: gesturbjarkason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7872,11 +7872,13 @@ with pkgs;
>  
>    avrgcclibc = throw "avrgcclibs are now separate packages, install avrbinutils, avrgcc and avrlibc";
>  
> -  avrbinutils = callPackage ../development/misc/avr/binutils {};
> +  avrbinutils      = callPackage ../development/misc/avr/binutils {};

Whenever multiple defs are aligned with extra spaces before the `=` in `all-packages.nix`, the defs are also formatted as a paragraph without extra newlines. So either remove the spaces or also remove the newlines.
