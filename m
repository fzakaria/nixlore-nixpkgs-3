From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: fix for cross compilation
Date: Sun, 17 Mar 2019 20:43:55 +0000
Message-ID: <57824.rc266258111@nixpkgs.nixlore.dev>
In-Reply-To: <57824.patch.bce7e3b58535@nixpkgs.nixlore.dev>
References: <57824@nixpkgs.nixlore.dev> <57824.patch.bce7e3b58535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57824#discussion_r266258111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmodbus/default.nix b/pkgs/development/libraries/libmodbus/default.nix
> @@ -8,6 +8,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0drnil8bzd4n4qb0wv3ilm9zvypxvwmzd65w96d6kfm7x6q65j68";
>    };
>  
> +  preConfigure = ''
> +    export ac_cv_func_malloc_0_nonnull=yes

Same concern as https://github.com/NixOS/nixpkgs/pull/57825#discussion_r266258047
