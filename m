From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.50 -> 5.51
Date: Sat, 26 Oct 2019 18:49:42 +0000
Message-ID: <69460.rc339311367@nixpkgs.nixlore.dev>
In-Reply-To: <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
References: <69460@nixpkgs.nixlore.dev> <69460.patch.1ec1fc26eb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69460#discussion_r339311367
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -56,7 +49,10 @@ stdenv.mkDerivation rec {
>      "--with-udevdir=$(out)/lib/udev"
>      ] ++ optional enableWiimote [ "--enable-wiimote" ]
>        ++ optional enableMidi    [ "--enable-midi" ]
> -      ++ optional enableSixaxis [ "--enable-sixaxis" ]);
> +      ++ optional enableSixaxis [ "--enable-sixaxis" ]
> +      ++ optional enableNfc     [ "--enable-nfc" ]
> +      ++ optional enableMesh    [ "--enable-mesh" ]
> +      ++ optional enableSap     [ "--enable-sap" ]);

sap needs json_c as an additional dependency.

I've pushed a commit to https://github.com/Moredread/nixpkgs/tree/bluez which also adds another flag (`--enable-health`) and enables all optional flags for `bluezFull`.

I've sorted the flags, so it might fail to merge to the master branch though.

Feel free to use the commit as basis for your PR or squash it into yours. :)
