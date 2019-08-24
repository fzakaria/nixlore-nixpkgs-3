From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 11:07:05 +0000
Message-ID: <67243.rc317354073@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317354073
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,60 @@
> [...]
> +  cfg = config.services.dynomite;
> +  configFile = pkgs.writeText "dynomite.yaml" "${cfg.config}";
> +in {
> +  options = {
> +    services.dynomite = {
> +      enable = mkEnableOption "dynomite server";
> +      config = mkOption {
> +        default = "";

Generally what we would do here is not include a `default` and then you would not require the `assertion` as the configuration won't build without a value for `config`.
