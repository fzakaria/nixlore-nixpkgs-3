From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Thu, 08 Nov 2018 18:10:08 +0000
Message-ID: <49802.rc232004397@nixpkgs.nixlore.dev>
In-Reply-To: <49802.rc232002729@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev> <49802.rc232002729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#discussion_r232004397
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -50,6 +53,38 @@ let
> [...]
> +  prometheus2Yml =
> +    if cfg2.configText != null then
> +      pkgs.writeText "prometheus.yml" cfg2.configText
> +    else generatedPrometheusYml;
> +
> +  cmdlineArgs2 = cfg2.extraFlags ++ [
> +    "--storage.tsdb.path=${cfg2.dataDir}/data/"
> +    "--config.file=${prometheusYml}"

Did some test of your new module - seems to be a error here - new prometheus2 configuration will not be generated. Thanks for your work! BR Erik
