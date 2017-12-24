From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Sun, 24 Dec 2017 07:46:23 +0000
Message-ID: <32979.rc158595697@nixpkgs.nixlore.dev>
In-Reply-To: <32979.rc158592977@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev> <32979.rc158592977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#discussion_r158595697
X-GitHub-Login: berce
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

I rearranged the optional stuff in patches and postPatch. Is that what you wanted?

Since speech-dispatcher ships with several speech engines, I think including RHVoice in the same way is convenient for the user. Would a NixOS module not make it only available in NixOS?
