From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntlm: add support for darwin
Date: Tue, 24 Jul 2018 04:35:26 +0000
Message-ID: <43993.rc204621429@nixpkgs.nixlore.dev>
In-Reply-To: <43993.rc204390356@nixpkgs.nixlore.dev>
References: <43993@nixpkgs.nixlore.dev> <43993.rc204390356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43993#discussion_r204621429
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cntlm/default.nix b/pkgs/tools/networking/cntlm/default.nix
> @@ -21,11 +26,17 @@ stdenv.mkDerivation rec {
> [...]
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ stdenv.lib.platforms.darwin;
>    };
> +} // stdenv.lib.optionalAttrs stdenv.isDarwin {
> +  CXX = "clang++";
> +  CC = "clang";
> +  CPP = "clang -E";
> +  CXXCPP = "clang++ -E";

I think the best is do as @Mic92 points out and remove the platform condition. Thanks for reviewing!
