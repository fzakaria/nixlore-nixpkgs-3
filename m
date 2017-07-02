From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox wrapper: add libudev to libs
Date: Sun, 02 Jul 2017 16:27:27 +0000
Message-ID: <27053.rc125187087@nixpkgs.nixlore.dev>
In-Reply-To: <27053.patch.b97747a05261@nixpkgs.nixlore.dev>
References: <27053@nixpkgs.nixlore.dev> <27053.patch.b97747a05261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27053#discussion_r125187087
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -48,7 +49,8 @@ let
>           ++ lib.optionals (cfg.enableQuakeLive or false)
>           (with xorg; [ stdenv.cc libX11 libXxf86dga libXxf86vm libXext libXt alsaLib zlib ])
>           ++ lib.optional (enableAdobeFlash && (cfg.enableAdobeFlashDRM or false)) hal-flash
> -         ++ lib.optional (config.pulseaudio or false) libpulseaudio;
> +         ++ lib.optional (config.pulseaudio or false) libpulseaudio
> +         ++ [ libudev ];

Adding it to line 50 seems better.
