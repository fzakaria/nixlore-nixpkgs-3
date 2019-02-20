From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xavs: build on darwin
Date: Wed, 20 Feb 2019 19:59:24 +0000
Message-ID: <56070.rc258652726@nixpkgs.nixlore.dev>
In-Reply-To: <56070.patch.23b1ab4b102d@nixpkgs.nixlore.dev>
References: <56070@nixpkgs.nixlore.dev> <56070.patch.23b1ab4b102d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56070#discussion_r258652726
X-GitHub-Login: LnL7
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

`substituteInPlace` can take multiple replace flags.
