From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sat, 09 Oct 2021 12:55:56 +0000
Message-ID: <85039.rc725484511@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc725483437@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc725483437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r725484511
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +      '';
> +    };
> +
> +    extraModules = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = "extra kernel modules to load";
> +      example = literalExpression ''[ "i7core_edac" ]'';

oh wow, that's straight-forward, thanks
