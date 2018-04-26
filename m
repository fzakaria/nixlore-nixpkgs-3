From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Thu, 26 Apr 2018 09:35:42 +0000
Message-ID: <34265.rc184327640@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#discussion_r184327640
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
> @@ -0,0 +1,60 @@
> [...]
> +    systemd.services.epmd = {
> +      description = "Erlang Port Mapper Daemon";
> +      after = [ "network.target" ];
> +      requires = [ "epmd.socket" ];
> +
> +      serviceConfig = {
> +        User = "nobody";
> +        Group = "nogroup";

We shouldn't be using nobody/nogroup - those are reserved for NFS. Instead either run with ```DynamicUser = true;``` (preferred) if possible or alternatively create a user/group for this.
