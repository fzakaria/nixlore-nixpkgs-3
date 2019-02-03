From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Sun, 03 Feb 2019 16:40:19 +0000
Message-ID: <51319.rc253309390@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc253309016@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc253309016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r253309390
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -0,0 +1,70 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig.ExecStart =
> +        let
> +          package = pkgs.dwm-status.override {
> +            enableAlsaUtils = elem "audio" cfg.order;
> +            enableNetwork = elem "network" cfg.order;

Closure sizes for enabled/disabled flags are

| flags enabled | Size |
| --- | --- |
| false | 65.2MB | 
| true | 99.9MB |

So having the flags turned on adds about 34.7MB / 53.2% to the closure size, which should be alright, given that people won't have to compile it themselves.
