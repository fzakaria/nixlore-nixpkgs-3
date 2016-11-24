From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix build on darwin
Date: Thu, 24 Nov 2016 09:18:32 +0000
Message-ID: <20684.rc89458785@nixpkgs.nixlore.dev>
In-Reply-To: <20684.patch.1f95524ab5bf@nixpkgs.nixlore.dev>
References: <20684@nixpkgs.nixlore.dev> <20684.patch.1f95524ab5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20684#discussion_r89458785
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -58,10 +58,10 @@ let
> [...]
>        '';
>  
> -    postFixup =
> +    postFixup = lib.optionalString (!stdenv.isDarwin)
>        ''
>          # initdb needs access to "locale" command from glibc.
> -        wrapProgram $out/bin/initdb --prefix PATH ":" ${glibc.bin}/bin
> +        wrapProgram $out/bin/initdb --prefix PATH ":" ${pkgs.glibc.bin}/bin

Is `pkgs.glibc` neccesary, I think it's fine to use `glibc` directly as long as it's not evaluated on darwin.
