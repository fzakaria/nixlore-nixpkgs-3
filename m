From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-gtk: fix usb redirection
Date: Tue, 20 Feb 2018 11:02:19 +0000
Message-ID: <35214.rc169284364@nixpkgs.nixlore.dev>
In-Reply-To: <35214.patch.54b432f52ddc@nixpkgs.nixlore.dev>
References: <35214@nixpkgs.nixlore.dev> <35214.patch.54b432f52ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35214#discussion_r169284364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -18,22 +19,33 @@ in stdenv.mkDerivation rec {
> [...]
>      "--with-gtk3"
>    ];
>  
> +  # usb redirection needs spice-client-glib-usb-acl-helper to run setuid root
> +  # the helper then uses polkit to check access
> +  # in nixos, enable this with
> +  # security.wrappers.spice-client-glib-usb-acl-helper.source =
> +  #   "${pkgs.spice_gtk}/bin/spice-client-glib-usb-acl-helper.real";

This could become a nixos module later.
