From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Wed, 29 Jan 2020 20:21:11 +0000
Message-ID: <77479.rc372610178@nixpkgs.nixlore.dev>
In-Reply-To: <77479.patch.6a79c61655f4@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev> <77479.patch.6a79c61655f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479#discussion_r372610178
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -244,9 +249,11 @@ let
> [...]
>  
> -      TimeoutStartSec = 0;
> +      Restart = "on-failure";
> +      RestartSec = 3;
> +      RemainAfterExit = true;
>        TimeoutStopSec = 120;
> -      Restart = "always";
> +      Type = "simple";

Isn't this the default?
