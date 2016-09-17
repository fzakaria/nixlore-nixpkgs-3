From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Sat, 17 Sep 2016 12:18:43 +0000
Message-ID: <18694.rc79282882@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79282212@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79282212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79282882
X-GitHub-Login: bachp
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

What is the best practice? If it is preferred to have the config as a nix expression I can change it.
