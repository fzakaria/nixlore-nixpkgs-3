From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Sun, 26 Aug 2018 20:56:20 +0000
Message-ID: <45469.rc212838694@nixpkgs.nixlore.dev>
In-Reply-To: <45469.rc212838678@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev> <45469.rc212838678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#discussion_r212838694
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -20,13 +19,38 @@ let
> [...]
>    };
>  
> +  wrappedPkgs = map (pkg:
> +    pkgs.stdenv.mkDerivation {
> +      name = "firejail-" + pkg.name;
> +      buildCommand = ''
> +        mkdir -p $out
> +        ln -s ${pkg}/* $out

Be careful not to include the glob in the quote though, so `"${pkg}"/*`
