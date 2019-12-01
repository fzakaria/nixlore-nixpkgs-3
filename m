From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twinkle: init at 1.10.2
Date: Sun, 01 Dec 2019 21:47:42 +0000
Message-ID: <74767.rc352375487@nixpkgs.nixlore.dev>
In-Reply-To: <74767.rc352360229@nixpkgs.nixlore.dev>
References: <74767@nixpkgs.nixlore.dev> <74767.rc352360229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74767#discussion_r352375487
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twinkle/default.nix b/pkgs/applications/networking/instant-messengers/twinkle/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    alsaLib
> +    speex
> +    ilbc
> +  ];
> +
> +  nativeBuildInputs = [ cmake bison flex wrapQtAppsHook ];
> +
> +  cmakeFlags = [ /* "-DWITH_G729=On" bcg729 missing */ "-DWITH_SPEEX=On" "-DWITH_ILBC=On" /* "-DWITH_DIAMONDCARD=On" breaks compilation */ ];

Still won't compile, created upstream issue https://github.com/LubosD/twinkle/issues/176
