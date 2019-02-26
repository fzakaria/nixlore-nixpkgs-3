From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 26 Feb 2019 12:59:28 +0000
Message-ID: <56411.rc260272721@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r260272721
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services = flip mapAttrs' cfg.containers (container: containerConfig:
> +      nameValuePair "${container}" {
> +        enable = true;
> +        serviceConfig = let

A lot of modules do the sort you do inside this `let` in the top-level let where `cfg` is defined. It would seperate building the containers from the systemd options quite nicely.

How would you feel about that?
