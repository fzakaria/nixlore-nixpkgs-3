From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Tue, 28 Apr 2020 23:39:09 +0000
Message-ID: <81917.rc416988025@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415771481@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415771481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r416988025
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -64,7 +65,7 @@ let
>            ++ lib.optional (cfg.enableFXCastBridge or false) fx_cast_bridge
>            ++ extraNativeMessagingHosts
>          );
> -      libs =   lib.optional stdenv.isLinux udev
> +      libs =   lib.optionals stdenv.isLinux [ udev libva ]

If I drop it from the wrapper it seems like it can't find it at runtime?
`   1 [Child 20523: MediaPDecoder #2]: D/PlatformDecoderModule libva library is missing`
