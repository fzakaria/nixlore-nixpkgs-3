From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Sat, 31 Aug 2019 15:02:32 +0000
Message-ID: <56411.rc319726890@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r319726890
X-GitHub-Login: edef1c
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

I'm confused what's going on here. Two layers of attrsets of path, but I'm uncertain what the values for this would even look like. To worsen my confusion, `generateUnit` doesn't seem to pick it up anywhere either.
