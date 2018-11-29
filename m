From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross-compilation fixes
Date: Thu, 29 Nov 2018 10:24:14 +0000
Message-ID: <51154.rc237428036@nixpkgs.nixlore.dev>
In-Reply-To: <51154.rc236914094@nixpkgs.nixlore.dev>
References: <51154@nixpkgs.nixlore.dev> <51154.rc236914094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51154#discussion_r237428036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -62,6 +62,9 @@ in stdenv.mkDerivation rec {
>    doCheck = true;
>  
>    postInstall = glib.flattenInclude + ''
> +    substituteInPlace $dev/bin/freetype-config \
> +      --replace ${buildPackages.pkgconfig} ${pkgconfig}

we also discuss this here: https://github.com/NixOS/nixpkgs/issues/51176
