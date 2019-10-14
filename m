From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 09:22:13 +0000
Message-ID: <71105.rc334391294@nixpkgs.nixlore.dev>
In-Reply-To: <71105.rc334371620@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.rc334371620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334391294
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pppd.nix b/nixos/modules/services/networking/pppd.nix
> @@ -0,0 +1,137 @@
> [...]
> +    maintainers = with maintainers; [ danderson ];
> +  };
> +
> +  options = {
> +    services.pppd = {
> +      package = mkOption {
> +        default = pkgs.ppp;
> +        defaultText = "pkgs.ppp";

There is probably a way to locally build the docs but I'm not quite sure how if you wanted to check
