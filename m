From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Wed, 28 Jun 2017 14:56:59 +0000
Message-ID: <26897.rc124564508@nixpkgs.nixlore.dev>
In-Reply-To: <26897.patch.bd562949cfa8@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev> <26897.patch.bd562949cfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#discussion_r124564508
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    environment.extraInit = ''
> +
> +      # reset TERM with new TERMINFO available (if any)
> +      export TERM=$TERM
> +    '';
> +
> +    security.sudo.extraConfig = ''

I am not sure whether everyone would want to have this on every machine. Adding some knob to disable this would help. Others probably also have an opinion on this.
