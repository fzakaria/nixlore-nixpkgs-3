From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana configuration
Date: Tue, 05 Feb 2019 18:38:10 +0000
Message-ID: <53874.rc253992956@nixpkgs.nixlore.dev>
In-Reply-To: <53874.patch.092eab722857@nixpkgs.nixlore.dev>
References: <53874@nixpkgs.nixlore.dev> <53874.patch.092eab722857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53874#discussion_r253992956
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -50,6 +50,166 @@ let
> [...]
> +  _filter = x: filterAttrs (k: v: k != "_module") x;
> +
> +  # http://docs.grafana.org/administration/provisioning/#datasources
> +  grafanaTypes.datasourceConfig = types.submodule {
> +    options = {
> +      name = mkOption {
> +        type = types.str;
> +        default = "Grafana";

Naming a grafana datasource "Grafana" is not a good idea IMHO. As this field is required in the UI as well, I wouldn't set a default here.
