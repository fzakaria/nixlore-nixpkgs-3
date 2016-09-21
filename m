From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 08:24:53 +0000
Message-ID: <18694.rc79782083@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79282212@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79282212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79782083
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

I'm a only a contributor like you, this was just a suggestion.
Maybe @zimbatm could review this one?
