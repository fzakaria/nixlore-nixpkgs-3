From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sat, 07 Dec 2019 11:01:17 +0000
Message-ID: <74767.rc355115610@nixpkgs.nixlore.dev>
In-Reply-To: <74767.rc355115428@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.rc355115428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r355115610
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    bison
> +    flex
> +    bcg729
> +  ];
> +
> +  cmakeFlags = [ "-DWITH_G729=On" "-DWITH_SPEEX=On" "-DWITH_ILBC=On" /* "-DWITH_DIAMONDCARD=On" seems ancient and broken */ ];
> +
> +  enableParallelBuilding = true;

Ah, the commit I mentioned is for cmake which this project uses. For meson it's for sure a default.
