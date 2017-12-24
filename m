From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Sun, 24 Dec 2017 03:30:43 +0000
Message-ID: <32979.rc158592977@nixpkgs.nixlore.dev>
In-Reply-To: <32979.patch.2e034c575ab6@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev> <32979.patch.2e034c575ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#discussion_r158592977
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -62,9 +66,15 @@ in stdenv.mkDerivation rec {
> [...]
> +  patches = [ ./add_rhvoice_module.patch ./set_nix_defaultModule.patch ];
> +
>    postPatch = ''
> -    substituteInPlace config/speechd.conf --replace "DefaultModule espeak" "DefaultModule ${selectedDefaultModule}"
> +    substituteInPlace config/speechd.conf --replace "nixDefault" "${selectedDefaultModule}"
> +    substituteInPlace config/speechd.conf --replace "sd_rhvoice" "${rhvoice}/bin/sd_rhvoice"
> +    substituteInPlace config/speechd.conf --replace "RHVoice.conf" "${rhvoice}/etc/RHVoice/RHVoice.conf"
> +    ${stdenv.lib.optionalString withPico ''

This conditional is not needed since the svox dependency can be compiled out. RHVoice, on the other hand, cannot so that one should get a conditional. Though, I would move enabling the rhvoice to a NixOS module.
