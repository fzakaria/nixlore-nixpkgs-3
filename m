From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thermald: add manual config generation
Date: Tue, 14 Aug 2018 20:10:12 +0000
Message-ID: <44923.rc210087072@nixpkgs.nixlore.dev>
In-Reply-To: <44923.rc209692731@nixpkgs.nixlore.dev>
References: <44923@nixpkgs.nixlore.dev> <44923.rc209692731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44923#discussion_r210087072
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -4,27 +4,392 @@ with lib;
> [...]
> +    then ""
> +    else "<${name}>\n" + (indent (builtins.concatStringsSep "\n" children)) + "\n</${name}>";
> +
> +  xmlElement = cfg: attr: mapXmlElement (x: x) cfg attr;
> +
> +  platformConfig = with types; submodule {
> +    options = {
> +      Name = mkOption {

Oh actually a couple options seem to be using `uuid`, so that's probably better
