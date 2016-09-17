From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Sat, 17 Sep 2016 12:09:05 +0000
Message-ID: <18694.rc79282753@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79282212@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79282212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79282753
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

I was looking for something similar but only found the `toJSON` builtin.
In the end I decided that it might be easier for to user to use the verbatim gitlab runner config.

As far as I understand you can still use nix variables inside the verbatim text?
