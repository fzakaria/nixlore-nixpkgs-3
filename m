From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtasn1: fix on darwin
Date: Tue, 11 Feb 2020 01:19:17 +0000
Message-ID: <79777.rc377409350@nixpkgs.nixlore.dev>
In-Reply-To: <79777.patch.ee52e539761e@nixpkgs.nixlore.dev>
References: <79777@nixpkgs.nixlore.dev> <79777.patch.ee52e539761e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79777#discussion_r377409350
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtasn1/default.nix b/pkgs/development/libraries/libtasn1/default.nix
> @@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ texinfo perl ];
>  
>    doCheck = true;
> +  preCheck = stdenv.lib.optionalString stdenv.isDarwin ''
> +    export DYLD_LIBRARY_PATH=`pwd`/lib/.libs
> +  '';

would you mind changing it so we can avoid the mass rebuild on NixOS?

    preCheck =
      if stdenv.isDarwin
      then "export DYLD_LIBRARY_PATH=`pwd`/lib/.libs"
      else null;
