From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Wed, 29 Jan 2020 20:28:56 +0000
Message-ID: <77479.rc372613608@nixpkgs.nixlore.dev>
In-Reply-To: <77479.rc372199154@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev> <77479.rc372199154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479#discussion_r372613608
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -204,8 +209,8 @@ let
>  
>      serviceConfig = {
>        ExecStart = concatStringsSep " \\\n  " ([
> -        "${pkgs.docker}/bin/docker run"
> -        "--rm"
> +        "${pkgs.docker}/bin/docker run -d"

Seems like this switches process oversight from Systemd to Docker itself. Is this because of Watchtower relying on docker being the process supervisor?
