From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.8.8 -> 1.11.0
Date: Thu, 16 Jan 2020 16:50:14 +0000
Message-ID: <77761.rc367532502@nixpkgs.nixlore.dev>
In-Reply-To: <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
References: <77761@nixpkgs.nixlore.dev> <77761.patch.9f9754ca9979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77761#discussion_r367532502
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -1,82 +1,37 @@
> [...]
>    buildInputs = [
> -    cmake curl openssl
> +    cmake curl openssl qtbase
>    ] ++ lib.optionals stdenv.isDarwin [
>      ApplicationServices Carbon Cocoa CoreServices ScreenSaver
> -  ] ++ lib.optionals stdenv.isLinux [ xlibsWrapper libX11 libXi libXtst libXrandr xinput ];
> +  ] ++ lib.optionals stdenv.isLinux [
> +    xlibsWrapper libX11 libXi libXtst libXrandr xinput avahi ];

I think the `]` should go on its own line for consistency with lines above.
