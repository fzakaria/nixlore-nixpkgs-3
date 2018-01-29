From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 29 Jan 2018 13:53:27 +0000
Message-ID: <33700.rc164436062@nixpkgs.nixlore.dev>
In-Reply-To: <33700.rc163998967@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.rc163998967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r164436062
X-GitHub-Login: roberth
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

I've ditched the `null` and put the default right in the option definition. That seems to just work.
