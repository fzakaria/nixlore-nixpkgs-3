From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Fri, 16 Aug 2019 10:38:43 +0000
Message-ID: <64607.rc314668956@nixpkgs.nixlore.dev>
In-Reply-To: <64607.rc314091350@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.rc314091350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r314668956
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -1,38 +1,72 @@
> [...]
>      "--enable-contrast"
> +    "--enable-dst-correction"
> +    "--enable-extras"
>    ] ++ stdenv.lib.optional withGimpPlugin "--with-gimp";
>  
> -  postInstall = stdenv.lib.optionalString withGimpPlugin ''
> +  postInstall = ''
> +    rm -f $out/bin/dcraw

Done.
