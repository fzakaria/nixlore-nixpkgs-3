From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: rewrite and restructure
Date: Tue, 13 Mar 2018 14:10:52 +0000
Message-ID: <36909.rc174144077@nixpkgs.nixlore.dev>
In-Reply-To: <36909.patch.f4d03b5c9cf2@nixpkgs.nixlore.dev>
References: <36909@nixpkgs.nixlore.dev> <36909.patch.f4d03b5c9cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36909#discussion_r174144077
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/minio.nix b/nixos/modules/services/monitoring/prometheus/exporters/minio.nix
> @@ -0,0 +1,71 @@
> [...]
> +      '';
> +    } // optionalAttrs config.services.minio.enable {
> +      default = "http://localhost:9000";
> +    };
> +
> +    minioAccessKey = mkOption {
> +      type = types.str;
> +      example = "BKIKJAA5BMMU2RHO6IBB";

Please use something that looks ... less ... real ...
