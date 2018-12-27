From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 18:34:50 +0000
Message-ID: <52852.rc244204676@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244204676
X-GitHub-Login: jokogr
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

Fair question, initially it was `pkgs.syncthing` which meant `pkgs.syncthing.bin`. This was a problem, since the `bin` output does not have the systemd service files.

By using  `pkgs.syncthing.out` the reference to the binaries got lost, so I thought to include `bin` as a systemd.package.
