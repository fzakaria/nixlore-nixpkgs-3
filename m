From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Wed, 05 Feb 2020 09:45:23 +0000
Message-ID: <77479.rc375151405@nixpkgs.nixlore.dev>
In-Reply-To: <77479.rc374934051@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev> <77479.rc374934051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479#discussion_r375151405
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -57,17 +57,13 @@ let
>          };
>  
>          log-driver = mkOption {
> -          type = types.str;
> -          default = "none";
> +          type = types.enum ["none" "json-file" "syslog" "journald" "gelf" "fluentd" "awslogs" "splunk" "etwlogs" "gcplogs"];
> +          default = config.virtualisation.docker.logDriver;

Done.
