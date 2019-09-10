From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Tue, 10 Sep 2019 01:14:46 +0000
Message-ID: <68378.rc322516330@nixpkgs.nixlore.dev>
In-Reply-To: <68378.rc322462537@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.rc322462537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322516330
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agents.nix b/nixos/modules/services/continuous-integration/buildkite-agents.nix
> @@ -173,80 +188,106 @@ in
> [...]
> +  config.systemd.services = mapAgents (name: cfg: {
> +    "${name}" =
>        { description = "Buildkite Agent";
>          wantedBy = [ "multi-user.target" ];
>          after = [ "network.target" ];
> -        path = cfg.runtimePackages ++ [ pkgs.coreutils ];
> +        path = cfg.runtimePackages ++ [ cfg.package pkgs.coreutils ];
> +        serviceConfig.StateDirectory = "buildkite-${cfg.userName}";

nice catch! I updated the PR to set it there.
