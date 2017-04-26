From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: Enable darwin build
Date: Wed, 26 Apr 2017 00:31:11 +0000
Message-ID: <25219.rc113343047@nixpkgs.nixlore.dev>
In-Reply-To: <25219.rc113303477@nixpkgs.nixlore.dev>
References: <25219@nixpkgs.nixlore.dev> <25219.rc113303477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25219#discussion_r113343047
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

Yeah, we also generally try to avoid passing in all of `darwin` and instead pass in the individual Frameworks we use. There's probably a better way to do this of course 😄
