From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libressl: add 3.1.3, default to it, remove 2.9
Date: Mon, 25 May 2020 08:42:34 +0000
Message-ID: <88195.rc429810326@nixpkgs.nixlore.dev>
In-Reply-To: <88195.patch.92f080181b98@nixpkgs.nixlore.dev>
References: <88195@nixpkgs.nixlore.dev> <88195.patch.92f080181b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88195#discussion_r429810326
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13949,10 +13949,10 @@ in
> [...]
>    inherit (callPackages ../development/libraries/libressl { })
> -    libressl_2_9
> -    libressl_3_0;
> +    libressl_3_0
> +    libressl_3_1;
>  
> -  libressl = libressl_3_0;
> +  libressl = libressl_3_1;

Also, I'd like to see a comment here, indicating future contributors, that `libressl` should always point to the latest version. See https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026 .
