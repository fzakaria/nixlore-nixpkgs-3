From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Sun, 04 Feb 2018 17:17:44 +0000
Message-ID: <34587.rc165850914@nixpkgs.nixlore.dev>
In-Reply-To: <34587.rc165840409@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.rc165840409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r165850914
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freeradius.nix b/nixos/modules/services/networking/freeradius.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        Whether to enable the freeradius server.
> +      '';
> +    };
> +
> +    configDir = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;

default value is set to /var/lib/freeradius. Without this parameter, the service will failed, so it makes sense to force default value. Default value for the `radiusd` command is `/etc/raddb`, should we use this ? I don't know about nixos policy on this.
