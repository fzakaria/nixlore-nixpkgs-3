From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Sun, 03 Mar 2019 12:07:58 +0000
Message-ID: <49802.rc261864229@nixpkgs.nixlore.dev>
In-Reply-To: <49802.patch.6f638b0383b7@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.patch.6f638b0383b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r261864229
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -4,31 +4,33 @@ with lib;
> [...]
> -      "--web.external-url ${cfg.webExternalUrl}"
> -    ) ++ (optional (cfg.logFormat != null)
> -      "--log.format ${cfg.logFormat}"
> -  );
> -in {
> -  options = {
> -    services.prometheus.alertmanager = {
> +  cfg2 = config.services.prometheus2.alertmanager;

A second instance/version of alertmanager does not make sense. Prometheus sends queries to alertmanager to trigger alerts, so one instance is enough.
