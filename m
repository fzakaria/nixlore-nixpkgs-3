From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Fri, 09 Oct 2020 21:34:04 +0000
Message-ID: <84324.rc502681061@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502681061
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,162 @@
> [...]
> +        description = ''
> +          Storage path for the received build environments.
> +        '';
> +      };
> +
> +      cacheLimit = mkOption {
> +        type = types.nullOr types.ints.u16;
> +        default = null;

I don't like the idea of using `null` to mean the default value because it makes the module documentation worse, since the `null` value isn't the actual default. I think it shouldn't be a problem to embed the program's default values here and drop the `nullOr`. Same for all the other `nullOr` options. This of course means that if the program changes its defaults, we'd run with old defaults, but since changing this usually breaks backwards compatibility, I don't expect them to be changed at all.
