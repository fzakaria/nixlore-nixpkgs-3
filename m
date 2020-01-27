From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/docker-containers.nix: enhance functionality
Date: Mon, 27 Jan 2020 16:52:10 +0000
Message-ID: <78366.rc371358510@nixpkgs.nixlore.dev>
In-Reply-To: <78366.rc371130708@nixpkgs.nixlore.dev>
References: <78366@nixpkgs.nixlore.dev> <78366.rc371130708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371358510
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -153,6 +163,24 @@ let
>            example = "/var/lib/hello_world";
>          };
>  
> +        containerDependencies = mkOption {

I think you might be reading a little too much into this. I have no intentions of providing support for service health checks here. This just achieves some basic unit ordering and takes down dependent units when one fails.
