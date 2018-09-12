From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-alertmanager module: implement meshing
Date: Wed, 12 Sep 2018 18:51:28 +0000
Message-ID: <46571.rc217148682@nixpkgs.nixlore.dev>
In-Reply-To: <46571.patch.8c2a63dab0eb@nixpkgs.nixlore.dev>
References: <46571@nixpkgs.nixlore.dev> <46571.patch.8c2a63dab0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46571#discussion_r217148682
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -16,20 +16,28 @@ in {
> [...]
>            User name under which Alertmanager shall be run.
>          '';
>        };
>  
>        group = mkOption {
>          type = types.str;
> -        default = "nogroup";
> +        default = "alertmanager";

If it does not matter, `DynamicUser` might be an option.
