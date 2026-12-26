From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlnj: 2026.3 -> 2026.4
Date: Sat, 26 Dec 2026 12:48:04 +0000
Message-ID: <607433.rc5060570975@nixpkgs.nixlore.dev>
In-Reply-To: <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
References: <607433@nixpkgs.nixlore.dev> <607433.patch.34bd758e55ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607433#discussion_r5060570975
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
> @@ -13,37 +13,37 @@
> [...]
> -    fetchSubmodules = true;
> -    hash = "sha256-DnKvuo+35P8npuc9hwN+eBWsOBVfTxL4mk4mzcYwBtk=";
> -  };
> -
> -  llvm = callPackage ./llvm.nix { inherit src version; };
>  
> +let
>    bootFile =

Another option is to put the `let .. in` inside the `finalAttrs:` lambda, which might be clearer.
