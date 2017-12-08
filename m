From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dillinger: init at 2017-10-08 with module and minimal test
Date: Fri, 08 Dec 2017 17:07:49 +0000
Message-ID: <32275.rc155826343@nixpkgs.nixlore.dev>
In-Reply-To: <32275.patch.ecf9d0240b07@nixpkgs.nixlore.dev>
References: <32275@nixpkgs.nixlore.dev> <32275.patch.ecf9d0240b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32275#discussion_r155826343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dillinger.nix b/nixos/modules/services/web-apps/dillinger.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = ''
> +        Port dillinger should listen on
> +      '';
> +    };
> +
> +    user = mkOption {
> +      type  = types.nullOr types.str;
> +      default = "nobody";

how about adding a `dillinger` user (most of such services use a custom user)
