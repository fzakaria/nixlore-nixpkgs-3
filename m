From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Wed, 20 May 2020 22:03:05 +0000
Message-ID: <88432.rc428333644@nixpkgs.nixlore.dev>
In-Reply-To: <88432.rc428320381@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.rc428320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r428333644
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -180,6 +206,9 @@ in {
>          Restart = "always";
>          User = "minecraft";
>          WorkingDirectory = cfg.dataDir;
> +      } // optionalAttrs (cfg.fifo != null) {
> +        StandardInput = "socket";

This is only true (as far as I know) for services with `@` at the end of the name. I tested it, and I can restart the server with `systemctl restart minecraft-server`.

The socket unit is just there to create the FIFO device.
