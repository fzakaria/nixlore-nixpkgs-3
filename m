From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:27:01 +0000
Message-ID: <71105.rc334393200@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.997a6f6f1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334393200
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,141 @@
> [...]
> +          --set LD_PRELOAD "${pkgs.libredirect}/lib/libredirect.so" \
> +          --set NIX_REDIRECTS "/var/run=/run/pppd"
> +      '';
> +    };
> +
> +    enabledConfigs = filter (f: f.enable) (attrValues cfg.peers);
> +
> +    mkEtc = cfg: {

May be worth renaming this variable
