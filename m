From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 11:21:20 +0000
Message-ID: <86488.rc418946261@nixpkgs.nixlore.dev>
In-Reply-To: <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418946261
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,266 @@
> [...]
> +      default = true;
> +      description = ''
> +        Whether users of the `wheel` group must
> +        provide a password to run commands as super user via <command>doas</command>.
> +      '';
> +    };
> +
> +    configFile = mkOption {

I'm very confused by the use of both `extraConfig` & `configFile` and how they interact.

Is there really a point to `configFile` when someone not wanting the configuration provided by this module can set `environment.etc."doas.conf"`?
