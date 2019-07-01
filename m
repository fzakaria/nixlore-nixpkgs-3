From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Mon, 01 Jul 2019 09:01:04 +0000
Message-ID: <63589.rc298945011@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc298756964@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc298756964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r298945011
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram \
> +            --config='${serviceConfig}/config.yaml'
> +        '';
> +        Restart = "always";
> +        DynamicUser = true;
> +        StateDirectory = baseNameOf dataDir;
> +        # TODO: uncomment this once mautrix-telegram v0.5.3 is out (https://github.com/tulir/mautrix-telegram/pull/332)
> +        #EnvironmentFile = cfg.environmentFile;

#63947 I will update it once the stable release is out
