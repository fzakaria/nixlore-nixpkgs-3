From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.50 -> 5.52
Date: Wed, 04 Dec 2019 19:42:34 +0000
Message-ID: <74995.rc353944957@nixpkgs.nixlore.dev>
In-Reply-To: <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
References: <74995@nixpkgs.nixlore.dev> <74995.patch.83655d69937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74995#discussion_r353944957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -54,9 +41,14 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-nfc"
> +    "--enable-sap"
> +    "--enable-sixaxis"
> +    "--enable-wiimote"
> +  ];
>  
>    # Work around `make install' trying to create /var/lib/bluetooth.
>    installFlags = "statedir=$(TMPDIR)/var/lib/bluetooth";

While at it, could you also convert `makeFlags` and `installFlags` to lists? It will come in handy with `_structruredAttrs`.
