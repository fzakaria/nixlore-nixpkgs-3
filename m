From: "RostakaGmfun" <RostakaGmfun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Wed, 15 May 2019 09:20:17 +0000
Message-ID: <53844.rc284162193@nixpkgs.nixlore.dev>
In-Reply-To: <53844.rc247328494@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev> <53844.rc247328494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#discussion_r284162193
X-GitHub-Login: RostakaGmfun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/saleae-logic/default.nix b/pkgs/development/tools/misc/saleae-logic/default.nix
> @@ -91,7 +92,7 @@ stdenv.mkDerivation rec {
>      description = "Software for Saleae logic analyzers";
>      homepage = http://www.saleae.com/;
>      license = licenses.unfree;
> -    platforms = [ "x86_64-linux" "i686-linux" ];
> +    platforms = subtractLists platforms.i686 platforms.linux;

Done
