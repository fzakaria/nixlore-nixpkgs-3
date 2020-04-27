From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Mon, 27 Apr 2020 15:11:13 +0000
Message-ID: <81917.rc415897679@nixpkgs.nixlore.dev>
In-Reply-To: <81917.rc415771481@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev> <81917.rc415771481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#discussion_r415897679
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

On `master` I don't see a direct dependency on `libva`.
(@colemickens mentioned that this is currently for the binary package only and I don't think our source build supports VA-API yet)
