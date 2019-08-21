From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warsow,warsow-engine: fix mirror URL
Date: Wed, 21 Aug 2019 12:47:41 +0000
Message-ID: <67184.rc316164420@nixpkgs.nixlore.dev>
In-Reply-To: <67184.patch.e79212611ea8@nixpkgs.nixlore.dev>
References: <67184@nixpkgs.nixlore.dev> <67184.patch.e79212611ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67184#discussion_r316164420
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/warsow/engine.nix b/pkgs/games/warsow/engine.nix
> @@ -24,6 +24,10 @@ in stdenv.mkDerivation (libs // rec {
>      libpng
>    ];
>  
> +  prePatch = stdenv.lib.optional stdenv.isAarch64 ''

how about `prePatch = stdenv.lib.optional !stdenv.isx86` ?
Even better, as `-msse2` is enabled by default on x86_64, you could also always remove the flag
