From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.3.6 -> 0.3.7
Date: Wed, 15 Feb 2017 14:33:10 +0000
Message-ID: <22832.rc101289209@nixpkgs.nixlore.dev>
In-Reply-To: <22832.rc101287604@nixpkgs.nixlore.dev>
References: <22832@nixpkgs.nixlore.dev> <22832.rc101287604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22832#discussion_r101289209
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -25,11 +31,12 @@ stdenv.mkDerivation rec {
> [...]
> -  ] ++ lib.optional synctexSupport "WITH_SYNCTEX=1";
> +    (optionalString synctexSupport "WITH_SYNCTEX=1")
> +  ];
>  
>    postInstall = ''
>      wrapProgram "$out/bin/zathura" \
> -      --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
> +      --prefix PATH ":" "${file}/bin" \

Seems superfluous to me with just one package. Do you want me to revert it?
