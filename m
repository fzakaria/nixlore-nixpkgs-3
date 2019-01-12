From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saleae-logic: 1.2.10 -> 1.2.28
Date: Sat, 12 Jan 2019 22:52:07 +0000
Message-ID: <53844.rc247328532@nixpkgs.nixlore.dev>
In-Reply-To: <53844.rc247328494@nixpkgs.nixlore.dev>
References: <53844@nixpkgs.nixlore.dev> <53844.rc247328494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53844#discussion_r247328532
X-GitHub-Login: bjornfor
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

With the "x86_64-linux" assert at the top of the expression, I guess using "platforms = platforms.linux" is fine as well.
