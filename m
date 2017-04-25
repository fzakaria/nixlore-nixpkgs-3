From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: Enable darwin build
Date: Tue, 25 Apr 2017 20:37:14 +0000
Message-ID: <25219.rc113303477@nixpkgs.nixlore.dev>
In-Reply-To: <25219.patch.68c6e5bc8baf@nixpkgs.nixlore.dev>
References: <25219@nixpkgs.nixlore.dev> <25219.patch.68c6e5bc8baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25219#discussion_r113303477
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -147,6 +149,6 @@ stdenv.mkDerivation rec {
>      homepage = http://opencv.org/;
>      license = stdenv.lib.licenses.bsd3;
>      maintainers = with stdenv.lib.maintainers; [viric flosse mdaiter];
> -    platforms = with stdenv.lib.platforms; linux;
> +    platforms = with stdenv.lib.platforms; [ linux darwin ];

I think this needs to be `linux ++ darwin`
