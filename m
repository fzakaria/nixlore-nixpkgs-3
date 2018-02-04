From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Sun, 04 Feb 2018 22:12:02 +0000
Message-ID: <34587.rc165860166@nixpkgs.nixlore.dev>
In-Reply-To: <34587.rc165840409@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev> <34587.rc165840409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#discussion_r165860166
X-GitHub-Login: dotlambda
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

Probably yes. I believe freeradius never writes to this directory, does it? If it doesn't, `/etc` makes sense.
It's always good to find inspiration in other distros: https://git.archlinux.org/svntogit/community.git/tree/trunk/freeradius.service?h=packages/freeradius
Depending on whether freeradius needs write access to the filesystem, you should consider `ProtectSystem=strict` and `ReadWritePaths`: https://www.freedesktop.org/software/systemd/man/systemd.exec.html

Btw, please amend/squash the commit(s) instead of adding new ones.
