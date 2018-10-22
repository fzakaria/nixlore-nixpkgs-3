From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] epson-workforce-635-nx625-series: init at 1.0.1
Date: Mon, 22 Oct 2018 09:40:19 +0000
Message-ID: <48752.rc226944982@nixpkgs.nixlore.dev>
In-Reply-To: <48752.rc226917143@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev> <48752.rc226917143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752#discussion_r226944982
X-GitHub-Login: jorsn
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

The package includes lgpl source code and proprietary object files which are (dynamically) linked against. Since the proprietary and lgpl parts are distributed in one rpm I don't think one may leave out the epson license even if splitting the package into two subpackages in nixpkgs.
