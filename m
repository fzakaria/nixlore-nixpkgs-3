From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Thu, 25 Jan 2018 23:28:14 +0000
Message-ID: <33700.rc163998967@nixpkgs.nixlore.dev>
In-Reply-To: <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r163998967
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -42,12 +44,42 @@ let
> [...]
> +    name = "nixpkgs";
> +    description = "An evaluation of NixPkgs; the top level attribute set of packages";
> +    check = builtins.isAttrs;
> +  };
> +
> +  _pkgs =
> +    if cfg.pkgs == null
> +    then import ../../.. { inherit (cfg) config overlays system; }

nit: This should be part of the config section, as:

```nix
{
  config = {
    _module.args.pkgs = cfg.pkgs;
    nixpkgs.pkgs = mkDefault (import ../../.. { inherit (cfg) config overlays system; });
  };
}
```
