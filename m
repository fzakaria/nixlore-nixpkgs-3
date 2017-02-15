From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.3.6 -> 0.3.7
Date: Wed, 15 Feb 2017 14:26:16 +0000
Message-ID: <22832.rc101287604@nixpkgs.nixlore.dev>
In-Reply-To: <22832.patch.806683545412@nixpkgs.nixlore.dev>
References: <22832@nixpkgs.nixlore.dev> <22832.patch.806683545412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22832#discussion_r101287604
X-GitHub-Login: 7c6f434c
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

`makeBinPath` will also handle a separate `bin` output, if it happens to appear; why change this line?
