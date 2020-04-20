From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Mon, 20 Apr 2020 06:27:49 +0000
Message-ID: <85570.rc411124180@nixpkgs.nixlore.dev>
In-Reply-To: <85570.rc411007474@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev> <85570.rc411007474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#discussion_r411124180
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -463,10 +463,15 @@ in
> [...]
> +              in lib.mkOptionType {
>                  name = "Toplevel NixOS config";
> -                merge = loc: defs: (import ../../lib/eval-config.nix {
> +                merge = loc: defs: (import (confPkgs.path + "/nixos/lib/eval-config.nix") {
>                    inherit system;
> +                  pkgs = confPkgs;
> +                  baseModules = import (confPkgs.path + "/nixos/modules/module-list.nix");
> +                  inherit (confPkgs) lib;

Ideally yes, but as older versions of nixpkgs didn't do this we need to pass all the arguments to stay compatible with older channels.
