From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 09:46:24 +0000
Message-ID: <56430.rc281013409@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992112@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281013409
X-GitHub-Login: pukkamustard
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

Updated the URL. System string works (`$pkgs.stdenv.targetPlatform.system`). Also added correct SHA256s for platforms. However only tested on `x86_64-linux`.
