From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix build on darwin
Date: Tue, 07 Apr 2020 00:45:38 +0000
Message-ID: <84458.rc404472021@nixpkgs.nixlore.dev>
In-Reply-To: <84458.rc404054681@nixpkgs.nixlore.dev>
References: <84458@nixpkgs.nixlore.dev> <84458.rc404054681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84458#discussion_r404472021
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -16,7 +16,10 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" "installedTests" ];
>  
> -  buildInputs = [ libxml2 bzip2 pango libintl ];
> +  buildInputs = [ libxml2 bzip2 pango libintl ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.libobjc ];
> +
> +  NIX_LDFLAGS = if stdenv.isDarwin then "-lobjc" else null;

Hehe, that's neat, didn't actually know it was possible to circumvent the problem this way (though that should ideally be the meaning of `foo = null` tbh.). 

If we want to target master then I think we do want this hack, preferably with a `FIXME` comment.
