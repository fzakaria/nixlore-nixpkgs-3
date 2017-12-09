From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Sat, 09 Dec 2017 12:51:19 +0000
Message-ID: <32045.rc155921933@nixpkgs.nixlore.dev>
In-Reply-To: <32045.rc155738401@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.rc155738401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155921933
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    system.activationScripts.lirc = ''
> +      if ! [ -d /run/lirc ]; then
> +        umask 027
> +        mkdir -p /run/lirc
> +        chown lirc:lirc /run/lirc
> +      fi
> +    '';

Thanks for your suggestions, but
 - SocketUser is already set,
 - SocketGroup is not needed, because Systemd takes the primary group of user given at SocketUser
 - DirectoryMode is by default 755, which is good enough.

Lircd needs to be owner (or at least "create rights") on the folder /run/lirc.
