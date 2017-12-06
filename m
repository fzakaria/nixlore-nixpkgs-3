From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Wed, 06 Dec 2017 10:42:28 +0000
Message-ID: <32212.rc155201080@nixpkgs.nixlore.dev>
In-Reply-To: <32212.patch.a8f1ebf52c9a@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev> <32212.patch.a8f1ebf52c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#discussion_r155201080
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat.nix b/nixos/modules/services/networking/nat.nix
> @@ -125,15 +125,15 @@ in
>        type = with types; listOf (submodule {
>          options = {
>            sourcePort = mkOption {
> -            type = types.int;
> +            type = types.either types.int (types.strMatching "[[:digit:]]+:[[:digit:]]+");
>              example = 8080;
> -            description = "Source port of the external interface";
> +            description = "Source port of the external interface; to specify a port range, use a string with a colon (e.g. \"60000:61000\")";

Not in favor of this. It's better to add an option `sourcePortRange` (e.g. `sourcePortRange = { start = 123; end = 456; }`). I mean, why specify something as a string that needs to be parsed when you can use a structured data type that doesn't need parsing?
