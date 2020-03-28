From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] connman: 1.37 -> 1.38
Date: Sat, 28 Mar 2020 22:16:53 +0000
Message-ID: <83473.rc399716177@nixpkgs.nixlore.dev>
In-Reply-To: <83473.patch.bffec3d88448@nixpkgs.nixlore.dev>
References: <83473@nixpkgs.nixlore.dev> <83473.patch.bffec3d88448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83473#discussion_r399716177
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
> @@ -89,11 +96,13 @@ in {
>        assertion = !config.networking.useDHCP;
>        message = "You can not use services.connman with networking.useDHCP";
>      }{
> +      # TODO: connman seemingly can be used along network manager and
> +      # connmanFull supports this - so this should be worked out somehow
>        assertion = !config.networking.networkmanager.enable;
>        message = "You can not use services.connman with networking.networkmanager";
>      }];

can you also open an issue? We have a tracker for these things.
