From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Thu, 25 Jan 2018 23:15:34 +0000
Message-ID: <33700.rc163996762@nixpkgs.nixlore.dev>
In-Reply-To: <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.patch.f2a45a47d4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r163996762
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -42,12 +44,42 @@ let
> [...]
>  {
>    options.nixpkgs = {
> +
> +    pkgs = mkOption {
> +      default = null;
> +      defaultText = "Situation-dependent; plain NixOS sets this to `null`.";
> +      type = types.nullOr pkgsType;
> +      example = literalExample ''import pkgs.path {}'';

That's sounds like a nice example of an infinite loop, if someone write that within a module.
Maybe use `<nixpkgs>` instead of `pkgs.path`.
