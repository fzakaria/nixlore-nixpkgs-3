From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Prometheus exporters
Date: Mon, 26 Dec 2016 08:35:36 +0000
Message-ID: <21422.rc93851480@nixpkgs.nixlore.dev>
In-Reply-To: <21422.patch.54e665fd6885@nixpkgs.nixlore.dev>
References: <21422@nixpkgs.nixlore.dev> <21422.patch.54e665fd6885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21422#discussion_r93851480
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/json-exporter.nix b/nixos/modules/services/monitoring/prometheus/json-exporter.nix
> @@ -0,0 +1,64 @@
> [...]
> +      description = "Prometheus exporter for JSON over HTTP";
> +      unitConfig.Documentation = "https://github.com/kawamuray/prometheus-json-exporter";
> +      wantedBy = [ "multi-user.target" ];
> +      script = ''
> +        exec ${pkgs.prometheus-json-exporter}/bin/prometheus-json-exporter \
> +          --port ${toString cfg.port} \
> +          ${cfg.url} ${cfg.configFile} \
> +          ${concatStringsSep " \\\n  " cfg.extraFlags}

same here: `script` -> `ExecStart`
