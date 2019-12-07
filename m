From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sat, 07 Dec 2019 10:57:09 +0000
Message-ID: <74767.rc355115428@nixpkgs.nixlore.dev>
In-Reply-To: <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.patch.367058a1ed73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r355115428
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

this is default https://github.com/NixOS/nixpkgs/commit/031138b7f02a0a182d2c6bc0bcd7fcff6494e9e3, no need to specify
