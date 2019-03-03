From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Sun, 03 Mar 2019 12:03:57 +0000
Message-ID: <49802.rc261864101@nixpkgs.nixlore.dev>
In-Reply-To: <49802.patch.978f25cabf60@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.patch.978f25cabf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r261864101
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -4,8 +4,10 @@ with lib;
>  
>  let
>    cfg = config.services.prometheus.exporters;
> +  cfg2 = config.services.prometheus2.exporters;

Having two sets of exports does not make any sense. Please remove these changes.
