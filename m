From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 15:07:59 +0000
Message-ID: <81917.rc415894940@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415771037@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415771037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r415894940
X-GitHub-Login: primeos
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

I was already wondering about this, because only the wrapper depends on `ffmpeg`. Do we build Firefox with a bundled version from Mozilla? Or did I miss something?

Apart from that `ffmpeg_4` would be nice to have in general :) E.g. Arch also builds with 4.x
