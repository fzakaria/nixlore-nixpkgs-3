From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Tue, 03 Sep 2019 08:25:57 +0000
Message-ID: <56411.rc320147861@nixpkgs.nixlore.dev>
In-Reply-To: <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev> <56411.patch.5308956121a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#discussion_r320147861
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/railcar.nix b/nixos/modules/virtualisation/railcar.nix
> @@ -0,0 +1,122 @@
> [...]
> +        options = {
> +          cmd = mkOption {
> +            type = types.string;
> +            description = "Command or script to run inside the container";
> +          };
> +
> +          mounts = mkOption {
> +            type = with types; attrsOf (submodule (mount));

Think it would be more idiomatic to call `submodule` when you define `mount`, since it’s never going to be used except by being passed to `submodule`.

```suggestion
            type = with types; attrsOf mount;
```
