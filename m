From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 05 Aug 2019 21:07:27 +0000
Message-ID: <55510.rc310792525@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc287607053@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc287607053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r310792525
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> [...]
> +    systemd.services."ensure-printers" = let
> +      cupsUnit = if config.services.printing.startWhenNeeded then "cups.socket" else "cups.service";
> +    in {
> +      description = "Ensure NixOS-configured CUPS printers";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ cupsUnit ];
> +      # for the service, this is actually not enough, because the socket file might still not exist at that point
> +      after = [ cupsUnit ];

Tried to elaborate. The gist is: regardless of being socket activated or an always running service, commands like `lpinfo -v` interact with cups through a UNIX socket. With service-based cups, this socket file is not yet created when the cups service gets into “activated” stage, which makes commands fail, while with socket activation, systemd will create the socket file upfront.
