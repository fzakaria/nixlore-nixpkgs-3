From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: add option to do automatic pruning
Date: Thu, 20 Jul 2017 18:51:22 +0000
Message-ID: <27503.rc128601157@nixpkgs.nixlore.dev>
In-Reply-To: <27503.patch.71145d74416e@nixpkgs.nixlore.dev>
References: <27503@nixpkgs.nixlore.dev> <27503.patch.71145d74416e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27503#discussion_r128601157
X-GitHub-Login: NeQuissimus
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

It runs according to the schedule below, not once a day, right?!
