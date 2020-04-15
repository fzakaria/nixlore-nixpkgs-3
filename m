From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support Canon iP72*0 and other printers - Work in progress, help needed
Date: Wed, 15 Apr 2020 20:35:48 +0000
Message-ID: <85325.rc409117809@nixpkgs.nixlore.dev>
In-Reply-To: <85325.patch.79250dfa7d03@nixpkgs.nixlore.dev>
References: <85325@nixpkgs.nixlore.dev> <85325.patch.79250dfa7d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85325#discussion_r409117809
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description = "Canon InkJet printer drivers for the ${models} series.";
> +    homepage = https://www.canon.co.uk/support/consumer_products/products/printers/inkjet/pixma_ip_series/pixma_ip7250.html?type=drivers&language=&os=linux;
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ turion ];

I can't help with the actual implementation or testing, but I can help you make ofborg happy: you need to add yourself as a maintainer for this to be valid. See [`maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) for more information, and my maintainers commit for an example: https://github.com/NixOS/nixpkgs/commit/ecf79a07e1cf1d895b058d33def554ae7c35283d.
