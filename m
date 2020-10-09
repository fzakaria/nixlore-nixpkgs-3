From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Fri, 09 Oct 2020 21:36:07 +0000
Message-ID: <84324.rc502681793@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502681793
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,162 @@
> [...]
> +        description = "Icecream package to use.";
> +      };
> +
> +      extraArgs = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        description = "Additional command line parameters.";
> +        example = "[ \"-v\" ]";

This renders it as a string, not a list. So it should be either `[ "v" ]` or `literalExample ''[ "v" ]''` instead. Same for icecreams option
