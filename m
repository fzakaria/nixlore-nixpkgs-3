From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: 2.1.1 -> 2.2.0
Date: Tue, 23 Jul 2019 08:55:42 +0000
Message-ID: <65293.rc306203684@nixpkgs.nixlore.dev>
In-Reply-To: <65293.patch.8d6f00a23425@nixpkgs.nixlore.dev>
References: <65293@nixpkgs.nixlore.dev> <65293.patch.8d6f00a23425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65293#discussion_r306203684
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -1,26 +1,20 @@
> [...]
> +    # ${version} on next bump
> +    url = "https://github.com/debauchee/barrier/archive/v2.1.2.tar.gz";
> +    sha256 = "0gzvzi713y0bwp0l0nsmz7zvfmk2janqyqjbcvzh1xddaw0r6v1a";
>    };
>  
>    buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat ];
> -  propagatedBuildInputs = with qt5; [ qtbase ];
> +  propagatedBuildInputs = [ qtbase ];

I think because of wrappers this won't need to be propagated anymore.
