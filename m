From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 19:40:25 +0000
Message-ID: <52852.rc244214667@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244214667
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

Ohh, I didn't check, you're right. `pkgs.syncthing.out` in `systemd.packages` should be good then. The binaries aren't needed in `systemd.packages` though, so that can be removed.
