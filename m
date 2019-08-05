From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 08:53:09 +0000
Message-ID: <65283.rc310500108@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310411068@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310411068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310500108
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +        The log level x2goserver will log at.
> +        Possible levels are: emerg, alert, crit, err, warning, notice, info, debug
> +      '';
> +    };
> +
> +    nxagentDefaultOptions = mkOption {
> +      type = types.listOf types.str;
> +      default = [ "-extension GLX" "-nolisten tcp" ];

It's default in the config, the GLX option was necessary for me to get some apps to run.
