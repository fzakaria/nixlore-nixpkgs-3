From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Fri, 08 Dec 2017 18:31:42 +0000
Message-ID: <32045.rc155843208@nixpkgs.nixlore.dev>
In-Reply-To: <32045.rc155738401@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.rc155738401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155843208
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

The folder is created to grant lircd write access. It creates a pid file and removes for any reason the socket.
I tried to follow your hints:
1. I replace it with "install -o vdr -g vdr -m 0750 -d /run/lirc", but for any reason, the folder is owned by root?!
2. If systemd creates the folder, the owner is root. So I used ExecStartPost to change the owner, which is to late for any reason?!

Thanks for your review, but I do not find an alternative solution.
