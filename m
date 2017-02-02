From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Thu, 02 Feb 2017 21:55:58 +0000
Message-ID: <22388.rc99229778@nixpkgs.nixlore.dev>
In-Reply-To: <22388.patch.d2130c5b529c@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.patch.d2130c5b529c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r99229778
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -550,11 +550,28 @@ in
> [...]
> +              interfaces = [ "eth0" "wlan0" ];
> +              miimon = 100;
> +              mode = "active-backup";
> +            };
> +            description = ''
> +              Options for the bonding driver.
> +              Documentation can be found in
> +              https://www.kernel.org/doc/Documentation/networking/bonding.txt

`<link xlink:href="https://www.kernel.org/doc/Documentation/networking/bonding.txt" />`
