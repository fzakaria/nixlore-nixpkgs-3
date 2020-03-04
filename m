From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: propagate system to nested configurations
Date: Wed, 04 Mar 2020 22:43:28 +0000
Message-ID: <81241.rc387979125@nixpkgs.nixlore.dev>
In-Reply-To: <81241.patch.ce416779bbb5@nixpkgs.nixlore.dev>
References: <81241@nixpkgs.nixlore.dev> <81241.patch.ce416779bbb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81241#discussion_r387979125
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -216,6 +216,14 @@ in
> [...]
>        '';
>      };
> +
> +    initialSystem = mkOption {
> +      type = types.str;
> +      internal = true;
> +      description = ''
> +        Preserved value of `system` passed to `eval-config.nix`.

```suggestion
        Preserved value of <literal>system</literal> passed to <literal>eval-config.nix</literal>.
```
