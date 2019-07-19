From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-nginx-exporter: switch to official version & general prometheus-exporters cleanup
Date: Fri, 19 Jul 2019 19:02:24 +0000
Message-ID: <65088.rc305487136@nixpkgs.nixlore.dev>
In-Reply-To: <65088.rc305485845@nixpkgs.nixlore.dev>
References: <65088@nixpkgs.nixlore.dev> <65088.rc305485845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65088#discussion_r305487136
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix b/nixos/modules/services/monitoring/prometheus/exporters/varnish.nix
> @@ -68,7 +68,6 @@ in
>    serviceOpts = {
>      path = [ pkgs.varnish ];
>      serviceConfig = {
> -      DynamicUser = true;

It needs to access /var/spool/varnish. Running as dynamic user, the exporter is unable to find varnish.
