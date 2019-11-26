From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters: fix nginx exporter startup
Date: Tue, 26 Nov 2019 00:07:06 +0000
Message-ID: <74198.rc350485530@nixpkgs.nixlore.dev>
In-Reply-To: <74198.patch.adc5ae70bf4f@nixpkgs.nixlore.dev>
References: <74198@nixpkgs.nixlore.dev> <74198.patch.adc5ae70bf4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74198#discussion_r350485530
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -197,6 +197,9 @@ in
>      services.prometheus.exporters.minio.minioAccessSecret = mkDefault config.services.minio.secretKey;
>    })] ++ [(mkIf config.services.rspamd.enable {
>      services.prometheus.exporters.rspamd.url = mkDefault "http://localhost:11334/stat";
> +  })] ++ [(mkIf config.services.nginx.enable {
> +    systemd.services.prometheus-nginx-exporter.after = [ "nginx.service" ];
> +    systemd.services.prometheus-nginx-exporter.bindsTo = [ "nginx.service" ];

Do we really need the `BindsTo`, or is a `Requires` good enough?

I assume the prometheus exporter can (and should!) keep running, even if somebody decides to stop nginx, so monitoring notices that quicker than realizing it's not able to get data from the exporter anymore.
