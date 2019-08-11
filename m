From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-blackbox-exporter: 0.12.0 -> 0.14.0, run tests and check config
Date: Sun, 11 Aug 2019 14:50:47 +0000
Message-ID: <66470.rc312742406@nixpkgs.nixlore.dev>
In-Reply-To: <66470.patch.c28ded36ef50@nixpkgs.nixlore.dev>
References: <66470@nixpkgs.nixlore.dev> <66470.patch.c28ded36ef50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66470#discussion_r312742406
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
> @@ -4,6 +4,13 @@ with lib;
>  
>  let
>    cfg = config.services.prometheus.exporters.blackbox;
> +
> +  checkConfig = file: pkgs.runCommand "checked-blackbox-exporter.conf" {
> +    preferLocalBuild = true;
> +    buildInputs = [ pkgs.prometheus-blackbox-exporter ]; } ''

Although we have `preferLocalBuild` here I guess that this may break in some cross-compilation environments: `pkgs.` references the package set for the target machine (see `pkgs/top-level/stage.nix` for further information), so when deploying an aarch64 target from a local x86_64 build host, you'd try to validate the exporter's config with a tool compiled against aarch64.

The easiest way to work around this here is to use `pkgs.buildPackages`.
