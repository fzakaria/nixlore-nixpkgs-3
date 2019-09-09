From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Multiple buildkite agent support
Date: Mon, 09 Sep 2019 21:26:43 +0000
Message-ID: <68378.rc322462537@nixpkgs.nixlore.dev>
In-Reply-To: <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev> <68378.patch.8d69a9d425f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378#discussion_r322462537
X-GitHub-Login: jonringer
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

serviceConfig is already defined below on line 270, you should move `StateDirectory = "buildkite-${cfg.userName}";` there
