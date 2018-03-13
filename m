From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-exporters: rewrite and restructure
Date: Tue, 13 Mar 2018 14:17:37 +0000
Message-ID: <36909.rc174146498@nixpkgs.nixlore.dev>
In-Reply-To: <36909.rc174144077@nixpkgs.nixlore.dev>
References: <36909@nixpkgs.nixlore.dev> <36909.rc174144077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36909#discussion_r174146498
X-GitHub-Login: WilliButz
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

Yeah sure :)
(I kept this from the original exporter module)
