From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xavs: build on darwin
Date: Wed, 20 Feb 2019 20:29:20 +0000
Message-ID: <56070.rc258662971@nixpkgs.nixlore.dev>
In-Reply-To: <56070.rc258652726@nixpkgs.nixlore.dev>
References: <56070@nixpkgs.nixlore.dev> <56070.rc258652726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56070#discussion_r258662971
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xavs/default.nix b/pkgs/development/libraries/xavs/default.nix
> @@ -18,7 +20,15 @@ stdenv.mkDerivation rec {
>      patchShebangs tools/patcheck
>      patchShebangs tools/regression-test.pl
>      patchShebangs tools/xavs-format
> -  '';
> +    '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace config.guess --replace 'uname -p' 'uname -m'
> +    substituteInPlace configure --replace '-O4' '-O3'
> +    substituteInPlace configure --replace ' -s ' ' '

Fixed, thanks.
