From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Mon, 05 Nov 2018 21:16:53 +0000
Message-ID: <49802.rc230915010@nixpkgs.nixlore.dev>
In-Reply-To: <49802.rc230909901@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.rc230909901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r230915010
X-GitHub-Login: azazel75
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

@benley It's centainly preferable to have just one user. As of now the data dir /var/lib/prometheus(2) is also the home of the user and that's is used to create the dir and to ensure that the dir is automatically owned by it. I have yet to find out what's the best way to proceed if the data dirs are two. What you advise me to do?
