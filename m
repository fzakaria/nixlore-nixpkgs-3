From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] [WIP] Build nixpkgs with gcc 8 by default
Date: Thu, 10 Jan 2019 18:12:26 +0000
Message-ID: <53760.rc246866087@nixpkgs.nixlore.dev>
In-Reply-To: <53760.rc246863485@nixpkgs.nixlore.dev>
References: <53760@nixpkgs.nixlore.dev> <53760.rc246863485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53760#discussion_r246866087
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      "--localstatedir=/var"
>    ] ++ stdenv.lib.optionals (openldap != null) [ "--with-ldap" "--with-ldapcrypto" ];
>  
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=pointer-compare" ];
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=pointer-compare" "-Wno-error=format-truncation" ];

I'd prefer this explicit error disabling.
