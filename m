From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-blackbox-exporter: 0.12.0 -> 0.14.0, run tests and check config
Date: Mon, 12 Aug 2019 08:58:04 +0000
Message-ID: <66470.rc312829617@nixpkgs.nixlore.dev>
In-Reply-To: <66470.rc312742406@nixpkgs.nixlore.dev>
References: <66470@nixpkgs.nixlore.dev> <66470.rc312742406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66470#discussion_r312829617
X-GitHub-Login: WilliButz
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

Thank's for clearing that up, I never really noticed this.
I saw this usage of `runCommand` with `preferLocalBuild` in a couple of other modules and got my copy-pasta from [here](https://github.com/NixOS/nixpkgs/blob/99930cadb46c5256a90dd50a050a3f40f1c35663/nixos/modules/services/monitoring/prometheus/default.nix#L43-L46).
