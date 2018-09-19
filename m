From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: Fix iOS cross build for 18.09
Date: Wed, 19 Sep 2018 16:31:01 +0000
Message-ID: <46904.rc218875360@nixpkgs.nixlore.dev>
In-Reply-To: <46904.rc218875078@nixpkgs.nixlore.dev>
References: <46904@nixpkgs.nixlore.dev> <46904.rc218875078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46904#discussion_r218875360
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -78,4 +78,8 @@ stdenv.mkDerivation rec {
>      license = licenses.zlib;
>      platforms = platforms.all;
>    };
> -}
> +} // stdenv.lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +  preConfigure = ''

That would be a mass rebuild.
