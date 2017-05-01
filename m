From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: Enable darwin build
Date: Mon, 01 May 2017 12:31:05 +0000
Message-ID: <25219.rc114120869@nixpkgs.nixlore.dev>
In-Reply-To: <25219.rc113303477@nixpkgs.nixlore.dev>
References: <25219@nixpkgs.nixlore.dev> <25219.rc113303477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25219#discussion_r114120869
X-GitHub-Login: LnL7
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

I feel like we should reach a consensus on inherit vs using the darwin attributeset directly. Neither of them has a clear advantage, but I would prefer one of these to be used more prominently throughout nixpkgs.
