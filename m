From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Fri, 31 Aug 2018 11:49:49 +0000
Message-ID: <45469.rc214328505@nixpkgs.nixlore.dev>
In-Reply-To: <45469.rc212838746@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev> <45469.rc212838746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#discussion_r214328505
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -20,13 +19,38 @@ let
> [...]
> +    pkgs.stdenv.mkDerivation {
> +      name = "firejail-" + pkg.name;
> +      buildCommand = ''
> +        mkdir -p $out
> +        ln -s ${pkg}/* $out
> +        rm $out/bin
> +        mkdir $out/bin
> +        for bin in ${pkg}/bin/*; do

Oh nevermind, I don't know why I thought they were subdirectories.
