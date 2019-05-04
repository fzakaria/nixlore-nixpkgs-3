From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sat, 04 May 2019 18:58:27 +0000
Message-ID: <56430.rc280992112@nixpkgs.nixlore.dev>
In-Reply-To: <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r280992112
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  guix-binary = pkgs.stdenv.mkDerivation rec
> +    { name = "guix-binary-${version}";
> +      version = "0.16.0";
> +
> +      src = pkgs.fetchurl {
> +        # TODO: make work on non x86_64 systems
> +        url = "https://alpha.gnu.org/gnu/guix/guix-binary-${version}.x86_64-linux.tar.xz";

Doesn't have `1.0.0` and also they recommend `https://ftp.gnu.org/gnu/guix/guix-binary-${version}.${pkgs.stdenv.targetPlatform.system}.tar.xz`.
I think that's the correct variable for the system string - not quite sure.
