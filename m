From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Thu, 29 Jun 2017 08:08:35 +0000
Message-ID: <26897.rc124736043@nixpkgs.nixlore.dev>
In-Reply-To: <26897.rc124564508@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev> <26897.rc124564508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#discussion_r124736043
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

@layus No, it means that it depends on your risk appetite.
