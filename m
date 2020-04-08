From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsvg: fix build on darwin
Date: Wed, 08 Apr 2020 13:02:50 +0000
Message-ID: <84458.rc405506781@nixpkgs.nixlore.dev>
In-Reply-To: <84458.rc404054681@nixpkgs.nixlore.dev>
References: <84458@nixpkgs.nixlore.dev> <84458.rc404054681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84458#discussion_r405506781
X-GitHub-Login: marsam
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

I'm inclined to the initial version, because is more easy to understand; but I don't mind updating it.  Please let me know if we are going to use this approach
