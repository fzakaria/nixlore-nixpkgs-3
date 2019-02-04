From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Mon, 04 Feb 2019 19:42:06 +0000
Message-ID: <51319.rc253615971@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc253309016@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc253309016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r253615971
X-GitHub-Login: Gerschtli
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

Thank you guys for the input. The `package` option seems to be a nice fit for this.
