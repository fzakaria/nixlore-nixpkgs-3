From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Fri, 09 Aug 2019 03:48:46 +0000
Message-ID: <53033.rc312320558@nixpkgs.nixlore.dev>
In-Reply-To: <53033.patch.cd3597b48649@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev> <53033.patch.cd3597b48649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#discussion_r312320558
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -310,6 +310,32 @@ let
> [...]
> +  vswitchInterfaceOpts = {name, ...}: {
> +
> +    options = {
> +
> +      name = mkOption {
> +        description = "Name of the interface";
> +        example = "eth0";
> +        type = types.string;

Don't use `types.string`, it's been deprecated for a long time, same for the `type` option #66346
