From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-nginx-exporter: switch to official version & general prometheus-exporters cleanup
Date: Fri, 19 Jul 2019 19:15:40 +0000
Message-ID: <65088.rc305491364@nixpkgs.nixlore.dev>
In-Reply-To: <65088.rc305491049@nixpkgs.nixlore.dev>
References: <65088@nixpkgs.nixlore.dev> <65088.rc305491049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65088#discussion_r305491364
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
> @@ -16,32 +16,40 @@ in
> [...]
>            ${concatStringsSep " \\\n  " cfg.extraFlags}
>        '';
>      };
>    };
> +  imports = [
> +    (mkRenamedOptionModule [ "telemetryEndpoint" ] [ "telemetryPath" ])
> +    (mkRemovedOptionModule [ "insecure" ] ''
> +      This option was replaced by 'prometheus.exporters.nginx.sslVerify' which defaults to true.

:+1:
