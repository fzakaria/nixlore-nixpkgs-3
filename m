From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Sat, 17 Sep 2016 11:44:27 +0000
Message-ID: <18694.rc79282212@nixpkgs.nixlore.dev>
In-Reply-To: <18694.patch.de38c1bca0b9@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.patch.de38c1bca0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79282212
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -0,0 +1,51 @@
> [...]
> +  configFile = pkgs.writeText "config.toml" cfg.configText;
> +in
> +{
> +  options.services.gitlab-runner = {
> +    enable = mkEnableOption "Gitlab Runner";
> +
> +    configText = mkOption {
> +      description = "Verbatim config.toml to use";

Recently I learned this alternative from roblabla to generate toml configuration from native nix expressions: 

https://github.com/Mic92/nixpkgs/blob/8fddcad3f9831d1961ffd8f6f35f14c759a99cdd/nixos/modules/services/monitoring/telegraf.nix#L11

If found it more readable, but your mileage may vary.
