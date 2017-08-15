From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module gitlab-runner: introduce configOptions and configFile
Date: Tue, 15 Aug 2017 13:28:57 +0000
Message-ID: <28293.rc133189010@nixpkgs.nixlore.dev>
In-Reply-To: <28293.patch.e6785422ae21@nixpkgs.nixlore.dev>
References: <28293@nixpkgs.nixlore.dev> <28293.patch.e6785422ae21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28293#discussion_r133189010
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -4,15 +4,60 @@ with lib;
> [...]
> +      type = types.path;
> +      default = pkgs.runCommand "config.toml" {
> +        buildInputs = [ pkgs.remarshal ];
> +      } ''
> +        remarshal -if json -of toml \
> +          < ${pkgs.writeText "config.json" (builtins.toJSON cfg.configOptions)} \
> +          > $out
> +      '';

This will rebuild the manual if `configOptions` is changed.

You could set `configFile` in the `config` section instead:

```services.gitlab-runner.configFile = mkIf (configOptions != null) (pkgs.runCommand "config.toml" ...);```

Also, if the user sets both `configFile` and `configOptions` this will automatically result in an error because `configFile` will be sett multiple times.
