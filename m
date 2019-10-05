From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fileshare: init at 0.2.4
Date: Sat, 05 Oct 2019 13:57:14 +0000
Message-ID: <70416.rc331747618@nixpkgs.nixlore.dev>
In-Reply-To: <70416.patch.40fae0b29857@nixpkgs.nixlore.dev>
References: <70416@nixpkgs.nixlore.dev> <70416.patch.40fae0b29857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70416#discussion_r331747618
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fileshare/default.nix b/pkgs/servers/fileshare/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sed -i 's,$(shell git rev-parse --short HEAD),/${version},g' Makefile
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig git ];
> +  buildInputs = [ libmicrohttpd ];
> +  
> +  buildPhase = ''
> +    make BUILD=release

better pass this as a makeFlags else you prevent someone from using custom hooks.
