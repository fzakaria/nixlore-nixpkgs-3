From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sat, 17 Dec 2016 16:08:34 +0000
Message-ID: <20869.rc92924086@nixpkgs.nixlore.dev>
In-Reply-To: <20869.patch.ae00ed30a876@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev> <20869.patch.ae00ed30a876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#discussion_r92924086
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -319,12 +325,29 @@ let
> [...]
> +          };
> +        };
> +      });
> +      default = [];
> +      example = [ { protocol = "tcp"; hostPort = 8080; containerPort = 80; } ];
>        description = ''
> -        Allow port forwarding from the host to the container. 
> +        List of forwarded ports from host to container. Each forwarded port is specified by protocol, hostPort and containerPort. By default, protocol is tcp and hostPort and containerPort are assumed to be the same if containerPort is not explicitly given.

Nitpick: I'd break this long line as it's a bit tedious to read, especially on larger resolutions.
