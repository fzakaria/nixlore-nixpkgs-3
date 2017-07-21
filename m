From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: add option to do automatic pruning
Date: Fri, 21 Jul 2017 14:55:00 +0000
Message-ID: <27503.rc128782426@nixpkgs.nixlore.dev>
In-Reply-To: <27503.rc128601157@nixpkgs.nixlore.dev>
References: <27503@nixpkgs.nixlore.dev> <27503.rc128601157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27503#discussion_r128782426
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -94,6 +94,37 @@ in
> [...]
> +
> +    autoPrune = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to periodically prune Docker resources. If enabled, a systemd timer will run
> +          <literal>docker system prune -f</literal> once a day.

Fixed in 1697684591492102ba8705f62fb2509b44ad1935.
