From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Tue, 28 Apr 2020 23:54:38 +0000
Message-ID: <81917.rc416993148@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415771037@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415771037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r416993148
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
>              ++ lib.optional ffmpegSupport ffmpeg

I asked in #build:mozilla.org. Apparently they don't require an ffmpeg to build (which is true, based on our derivation). My guess is the thing in tree is a wrapper, but I didn't look; I'm afraid of falling down a rabbit hole.
