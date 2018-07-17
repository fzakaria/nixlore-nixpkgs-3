From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Tue, 17 Jul 2018 18:03:41 +0000
Message-ID: <43670.rc203122912@nixpkgs.nixlore.dev>
In-Reply-To: <43670.rc203106137@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev> <43670.rc203106137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#discussion_r203122912
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -45,7 +49,7 @@ with pkgs;
>      by Hydra.
>    '';
>  
> -  tests = recurseIntoAttrs (callPackages ../test {});
> +  tests = callPackages ../test {};

it definitively shouldn't be recursed for nix-env tho, nobody is going to want to install `cc-wrapper-test`. 😄
