From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus/alertmanager: use DynamicUser instead of nobody
Date: Wed, 10 Apr 2019 16:23:31 +0000
Message-ID: <59270.rc274048760@nixpkgs.nixlore.dev>
In-Reply-To: <59270.rc274025988@nixpkgs.nixlore.dev>
References: <59270@nixpkgs.nixlore.dev> <59270.rc274025988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59270#discussion_r274048760
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -152,10 +136,8 @@ in {
>          wantedBy = [ "multi-user.target" ];
>          after    = [ "network.target" ];
>          serviceConfig = {
> -          User = cfg.user;
> -          Group = cfg.group;
>            Restart  = "always";
> -          PrivateTmp = true;
> +          DynamicUser = true;

We can remove it because `DynamicUser` implies `PrivateTmp`.
