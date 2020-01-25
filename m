From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pymol: 2.1.0 -> 2.3.0
Date: Sat, 25 Jan 2020 10:33:17 +0000
Message-ID: <78437.rc370926290@nixpkgs.nixlore.dev>
In-Reply-To: <78437.patch.337662855748@nixpkgs.nixlore.dev>
References: <78437@nixpkgs.nixlore.dev> <78437.patch.337662855748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78437#discussion_r370926290
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -18,35 +13,44 @@ let
> [...]
> +    rev = "v${version}";
> +    sha256 = "175cqi6gfmvv49i3ws19254m7ljs53fy6y82fm1ywshq2h2c93jh";
>    };
>  
> -  buildInputs = [ python3Packages.numpy glew freeglut libpng libxml2 tk freetype msgpack ];
> -  NIX_CFLAGS_COMPILE = "-I ${libxml2.dev}/include/libxml2";
> +  buildInputs = [ python3Packages.numpy glew glm freeglut libpng libxml2 tk freetype msgpack ];
> +  NIX_CFLAGS_COMPILE = "-I ${libxml2.dev}/include/libxml2 -Wno-error=format-security";

This better done ny setting `hardeningDisable = [ "format" ];`
