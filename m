From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sat, 03 Dec 2016 05:26:07 +0000
Message-ID: <20869.rc90751377@nixpkgs.nixlore.dev>
In-Reply-To: <20869.rc90751100@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev> <20869.rc90751100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#discussion_r90751377
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -318,6 +319,16 @@ let
>        '';
>      };
>  
> +    hostPort = mkOption {
> +      type = types.nullOr types.string;

`--port` of `systemd-nspawn` can take a more general form such as`tcp:443:80` (see the following excerpt from systemd-nspawn man page) so for the time being, it's good to be a string than an integer. As for `types.string`, what is the most modern way now?
```
-p, --port=
           If private networking is enabled, maps an IP port on the host onto an IP port on
           the container. Takes a protocol specifier (either "tcp" or "udp"), separated by a
           colon from a host port number in the range 1 to 65535, separated by a colon from
           a container port number in the range from 1 to 65535. The protocol specifier and
           its separating colon may be omitted, in which case "tcp" is assumed. The
           container port number and its colon may be omitted, in which case the same port
           as the host port is implied. This option is only supported if private networking
           is used, such as with --network-veth, --network-zone= --network-bridge=.
```
