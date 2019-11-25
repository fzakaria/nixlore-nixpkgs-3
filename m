From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 25 Nov 2019 23:46:25 +0000
Message-ID: <71328.rc350480489@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r350480489
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,44 @@
> [...]
> +      default = [];
> +      type = types.listOf types.str;
> +      description = ''
> +        A list of named network namespaces to create.
> +      '';
> +    };
> +  };
> +  config = mkIf (builtins.length cfg.namespaces != 0) {

I think you should be doing one unit per network namespace. Otherwise failures in one only show up as failures for all of them. Being able to stop/start them individually might also be nice.
