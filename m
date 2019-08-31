From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Sat, 31 Aug 2019 14:52:34 +0000
Message-ID: <56411.rc319726558@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r319726558
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    containers = mkOption {
> +      default = {};
> +      description = "Declarative container configuration";
> +      type = with types; loaOf (submodule ({ name, config, ... }: {
> +        options = {
> +          cmd = mkOption {
> +            type = types.string;

<nitpick level="intense">It'd be super cool if I can specify this as `listOf string` as well so it doesn't generate a shell script.</nitpick>
