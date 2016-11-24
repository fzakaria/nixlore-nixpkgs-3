From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Infinoted service: create service
Date: Thu, 24 Nov 2016 21:39:44 +0000
Message-ID: <20690.rc89547703@nixpkgs.nixlore.dev>
In-Reply-To: <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
References: <20690@nixpkgs.nixlore.dev> <20690.patch.b4742876c00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20690#discussion_r89547703
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
> @@ -0,0 +1,156 @@
> [...]
> +  cfg = config.services.infinoted;
> +in {
> +  options.services.infinoted = {
> +    enable = mkEnableOption "infinoted";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.libinfinity.override { daemon = true; };

Please specify `defaultText`, otherwise this needs to be built in order to build the manual.
