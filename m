From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Sun, 19 Aug 2018 14:28:44 +0000
Message-ID: <45328.rc211104877@nixpkgs.nixlore.dev>
In-Reply-To: <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev> <45328.patch.88cd633ea4de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#discussion_r211104877
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13464,7 +13464,7 @@ with pkgs;
>      libdrm = if stdenv.isLinux then libdrm else null;
>      abiCompat = config.xorg.abiCompat # `config` because we have no `xorg.override`
>        or (if stdenv.isDarwin then "1.18" else null); # 1.19 needs fixing on Darwin
> -  } // { inherit xlibsWrapper; } );
> +  } // { inherit xlibsWrapper; } ) [ "packages" ]);

Need to remove the `"packages"` attribute from `xorg`'s scope. Otherwise it gets merged into the main attribute set and makes `lambdabot` fail. I don't yet know why it's not a problem to have `"callPackage"`, etc from `makeScope` 

https://github.com/NixOS/nixpkgs/blob/8014c7f186afb66ae746d6b1af9ce4510fb55eae/pkgs/top-level/splice.nix#L27-L28

https://github.com/NixOS/nixpkgs/blob/8014c7f186afb66ae746d6b1af9ce4510fb55eae/lib/customisation.nix#L194-L203

They should probably also be removed. Should this be done in `all-packages.nix` or `splice.nix`?
