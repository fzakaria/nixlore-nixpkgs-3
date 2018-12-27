From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 23:46:52 +0000
Message-ID: <52852.rc244241711@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244241711
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -120,9 +120,9 @@ in {
>        allowedUDPPorts = [ 21027 ];
>      };
>  
> -    systemd.packages = [ pkgs.syncthing ];
> +    systemd.packages = [ pkgs.syncthing.out pkgs.syncthing.bin ];

In what way does putting it in `systemd.packages` make it get installed? It shouldn't. If by "install" you mean having it accessible in `$PATH`, then `environment.systemPackages` is what you want (and I suspect you do). In NixOS it doesn't make sense to "install" something just to have it be built. Either it's needed (and then you refer to it where you need it and it gets available like this), or it's not needed (so you don't refer to it and it won't be available). There's no notion of installing it just to have it installed.
