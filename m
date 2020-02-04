From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Tue, 04 Feb 2020 21:30:58 +0000
Message-ID: <77479.rc374934051@nixpkgs.nixlore.dev>
In-Reply-To: <77479.patch.6a79c61655f4@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev> <77479.patch.6a79c61655f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479#discussion_r374934051
X-GitHub-Login: benley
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

Oh, I like this!  Deriving the default from whatever the docker daemon is configured to do is probably better than having a hardcoded default for declarative containers in here.  To make this simpler, perhaps make this option a `nullOr str`, with `null` being the default, and only include a `--log-driver=` argument if this option has a non-default value?
