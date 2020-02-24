From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.20.1 -> 0.20.5
Date: Mon, 24 Feb 2020 11:59:50 +0000
Message-ID: <79203.rc383225618@nixpkgs.nixlore.dev>
In-Reply-To: <79203.patch.7d553eea3a1a@nixpkgs.nixlore.dev>
References: <79203@nixpkgs.nixlore.dev> <79203.patch.7d553eea3a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79203#discussion_r383225618
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,15 @@ let
>  
>    pkg = self: stdenv.mkDerivation rec {
>      pname = "hex";
> -    version = "0.20.1";
> +    version = "0.20.5";
>  
> +    # How to obtain `sha256`:
> +    # nix-prefetch-url --unpack https://github.com/hexpm/hex/archive/v${version}.tar.gz

Frankly, this pattern is true of every single `fetchFromGitHub` case, as a result I'm not sure this comment is well-deserved here. (Or one could also use `nix-prefetch-github`).
