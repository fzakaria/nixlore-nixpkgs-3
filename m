From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Thu, 07 Dec 2017 09:22:20 +0000
Message-ID: <32045.rc155466814@nixpkgs.nixlore.dev>
In-Reply-To: <32045.rc153705542@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.rc153705542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155466814
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,86 @@
> [...]
> +    environment.etc."lirc/lirc_options.conf".text = cfg.options;
> +
> +    environment.systemPackages = [ pkgs.lirc ];
> +
> +    system.activationScripts.lirc = ''
> +      umask 027
> +      mkdir -p /var/run/lirc
> +      chown -R lirc:lirc /var/run/lirc

There are a few things here:
 1) the mkdir/chown lines can be combined using ```install``` instead, *but*
 2) it's superfluous as the /run/lirc directory will be automatically created by the ```ListenStream``` bit on your socket configuration ref ```man systemd.socket```.
