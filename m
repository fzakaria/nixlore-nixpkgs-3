From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 13:13:54 +0000
Message-ID: <24676.rc110157459@nixpkgs.nixlore.dev>
In-Reply-To: <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev> <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676#discussion_r110157459
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  preInstall = ''
> +    ls
> +    patchShebangs lib/
> +    head lib/cups/filter/est6550_Authentication
> +
> +    gunzip                share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS.gz
> +    sed -i "s+/usr+$out+" share/cups/model/Toshiba/TOSHIBA_ColorMFP_CUPS

is there only one /usr to patch?
