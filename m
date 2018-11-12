From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Mon, 12 Nov 2018 11:26:50 +0000
Message-ID: <49802.rc232622586@nixpkgs.nixlore.dev>
In-Reply-To: <49802.rc230909901@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.rc230909901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r232622586
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -4,8 +4,11 @@ with lib;
>  
>  let
>    cfg = config.services.prometheus;
> +  cfg2 = config.services.prometheus2;
>    promUser = "prometheus";
>    promGroup = "prometheus";
> +  prom2User = "prometheus2";

You can also create the directory with
```
serviceConfig =  { StateDirectory = "prometheus2" };
```
in the systemd config
