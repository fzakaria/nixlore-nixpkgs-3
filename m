From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay: 0.12.055 -> 0.12.1.3
Date: Sat, 11 Mar 2017 16:52:50 +0000
Message-ID: <23580.rc105537300@nixpkgs.nixlore.dev>
In-Reply-To: <23580.patch.d4d251d1e7dc@nixpkgs.nixlore.dev>
References: <23580@nixpkgs.nixlore.dev> <23580.patch.d4d251d1e7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23580#discussion_r105537300
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/dashpay.nix b/pkgs/applications/altcoins/dashpay.nix
> @@ -1,25 +1,41 @@
> [...]
>  
> -  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ];
> +  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
> +                    ++ optional with_gui "--with-gui=qt4"
> +                    ++ optional (!with_gui) "--with-gui=no"
> +                    ++ optional enable_upnp "--enable-upnp-default"
> +                    ++ optional disable_wallet "--disable-wallet"
> +                    ++ optional disable_daemon "--disable-wallet"

Copy&paste error?
