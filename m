From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm_gtk_greeter: fix configureFlags to not be one long string
Date: Wed, 13 Mar 2019 04:47:47 +0000
Message-ID: <57560.rc264973342@nixpkgs.nixlore.dev>
In-Reply-To: <57560.patch.7971975f29dc@nixpkgs.nixlore.dev>
References: <57560@nixpkgs.nixlore.dev> <57560.patch.7971975f29dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57560#discussion_r264973342
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
> @@ -23,18 +23,21 @@ stdenv.mkDerivation rec {
> [...]
>      "--localstatedir=/var"
>      "--sysconfdir=/etc"
>      "--disable-indicator-services-command"
> -    "--enable-at-spi-command=${at-spi2-core}/libexec/at-spi-bus-launcher  --launch-immediately"
>    ] ++ stdenv.lib.optional useGTK2 "--with-gtk2";
>  
> +  preConfigure = ''
> +    configureFlagsArray+=( --enable-at-spi-command="${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately" )

*facepalm

What I probably meant to do
