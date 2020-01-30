From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Thu, 30 Jan 2020 00:19:08 +0000
Message-ID: <77479.rc372702186@nixpkgs.nixlore.dev>
In-Reply-To: <77479.rc372199154@nixpkgs.nixlore.dev>
References: <77479@nixpkgs.nixlore.dev> <77479.rc372199154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479#discussion_r372702186
X-GitHub-Login: misuzu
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

> I'm not sure about daemonizing the container. One of the nice things about keeping it in the foreground is that systemd can know when the container crashes and report it in `systemctl status` output, making these services behave somewhat more like normal systemd units. What do you think?

```docker run``` process consumes memory without doing much and breaks logging. This also makes declared containers "special" because they behave in a way that is not obvious from docker container management perspective.

> Seems like this switches process oversight from Systemd to Docker itself. Is this because of Watchtower relying on docker being the process supervisor?

Yes
