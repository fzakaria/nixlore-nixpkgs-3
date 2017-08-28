From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 28 Aug 2017 19:43:55 +0000
Message-ID: <27688.rc135614952@nixpkgs.nixlore.dev>
In-Reply-To: <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.patch.c1bed05e3417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r135614952
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -116,6 +116,40 @@ let
> [...]
> +      nextHop = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = "IPv${toString v} address of the next hop.";
> +      };
> +
> +      options = mkOption {
> +        type = types.str;

I think it would be more appropriate to use an attrset of strings here. That also makes it more easily to override.
