From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make hash-breaking cleanups avoided in #26007
Date: Mon, 26 Jun 2017 21:56:34 +0000
Message-ID: <26881.rc124132397@nixpkgs.nixlore.dev>
In-Reply-To: <26881.patch.95c8277701fb@nixpkgs.nixlore.dev>
References: <26881@nixpkgs.nixlore.dev> <26881.patch.95c8277701fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26881#discussion_r124132397
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -17,7 +16,7 @@ stdenv.mkDerivation rec {
>      sha256 = "c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1";
>    };
>  
> -  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +  postPatch = stdenv.lib.optionalString hostPlatform.isDarwin ''
>      substituteInPlace configure \
>        --replace '/usr/bin/libtool' 'ar' \

An impurity like /usr/bin/ seems worth patching out regardless of the platform, right?
