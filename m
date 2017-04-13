From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 23:02:26 +0000
Message-ID: <24871.rc111504344@nixpkgs.nixlore.dev>
In-Reply-To: <24871.rc111489798@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev> <24871.rc111489798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#discussion_r111504344
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -14,13 +14,17 @@ in stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig libxslt ];
> -  buildInputs = [ xz /* zlib */ ];
> +  buildInputs = [ xz ];

This derivation requires `liblzma.so` from `xz.crossDrv.out`, so I don't think that will work.
