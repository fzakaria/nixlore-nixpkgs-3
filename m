From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Sat, 31 Aug 2019 18:20:07 +0000
Message-ID: <56411.rc319732476@nixpkgs.nixlore.dev>
In-Reply-To: <56411.rc319726890@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.rc319726890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r319732476
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,84 @@
> [...]
> +        options = {
> +          cmd = mkOption {
> +            type = types.string;
> +            description = "Command or script to run inside the container";
> +          };
> +
> +          mounts = mkOption {
> +            type = with types; attrsOf (attrsOf path);

Well mounts as an `attrset` because it's like `{ "/data" = ... }` where `...` is also an attrset of metadata for the mount (i.e. the source, additional flags, etc). `generateUnit` only passes it through to `ociTools.buildContainer`.

I think looking at the ociTools docs makes this slightly less confusing. Although maybe I should add a better descriptive comment :thinking:
