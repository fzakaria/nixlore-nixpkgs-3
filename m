From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Fri, 13 Dec 2019 12:51:58 +0000
Message-ID: <75247.rc357630665@nixpkgs.nixlore.dev>
In-Reply-To: <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.patch.d467c59825b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r357630665
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -1,30 +1,18 @@
> [...]
> -  swayJoined = pkgs.symlinkJoin {
> -    name = "sway-joined";
> -    paths = [ swayWrapped swayPackage ];
> -  };
> +  swayPackage = pkgs.sway.override(
> +    { extraSessionCommands = cfg.extraSessionCommands; }
> +    // (optionalAttrs cfg.useBaseWrapper { withBaseWrapper = true; })
> +    // (optionalAttrs cfg.useGTKWrapper { withGTKWrapper = true; })

Shouldn't we just set these values unconditionally, e.g. `withBaseWrapper = cfg.useBaseWrapper`? That way we could change the defaults for the package options independently of this module.

Also: This shouldn't work as expected due to `withBaseWrapper ? true`.
