From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: fix for cross compilation
Date: Sun, 24 Mar 2019 06:37:01 +0000
Message-ID: <57824.rc268420065@nixpkgs.nixlore.dev>
In-Reply-To: <57824.patch.bce7e3b58535@nixpkgs.nixlore.dev>
References: <57824@nixpkgs.nixlore.dev> <57824.patch.bce7e3b58535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57824#discussion_r268420065
X-GitHub-Login: Mic92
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
> +    export ac_cv_func_realloc_0_nonnull=yes
> +  '';

Usually it is enough to pass this to configureFlags like this:

```nix
configureFlags = [
  "ac_cv_func_realloc_0_nonnull=yes"
  "ac_cv_func_malloc_0_nonnull=yes"
];
```
