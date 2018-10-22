From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epson-workforce-635-nx625-series: init at 1.0.1
Date: Mon, 22 Oct 2018 07:26:37 +0000
Message-ID: <48752.rc226917143@nixpkgs.nixlore.dev>
In-Reply-To: <48752.patch.e0809da91bae@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev> <48752.patch.e0809da91bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752#discussion_r226917143
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      To use the driver adjust your configuration.nix file:
> +        services.printing = {
> +          enable = true;
> +          drivers = [ pkgs.${name} ];
> +        };
> +    '';
> +    downloadPage = https://download.ebz.epson.net/dsc/du/02/DriverDownloadInfo.do?LG2=EN&CN2=&DSCMI=16857&DSCCHK=4334d3487503d7f916ccf5d58071b05b7687294f;
> +    license = with lib.licenses; [ lgpl21 epson ];

If the whole source code is dual-licensed, dropping epson is better because it can be built on hydra then.
