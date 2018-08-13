From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Mon, 13 Aug 2018 16:10:26 +0000
Message-ID: <44923.rc209669018@nixpkgs.nixlore.dev>
In-Reply-To: <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.patch.64223a2c1b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r209669018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +    else "<${name}>\n" + (indent (builtins.concatStringsSep "\n" children)) + "\n</${name}>";
> +
> +  xmlElement = cfg: attr: mapXmlElement (x: x) cfg attr;
> +
> +  platformConfig = with types; submodule {
> +    options = {
> +      Name = mkOption {
> +        type = string;

All `string`s should be `str`s instead, see https://github.com/NixOS/nixpkgs/blob/249ba3d3ed76e34f61ab7bb2024b013f3feaafb9/lib/types.nix#L210-L212
