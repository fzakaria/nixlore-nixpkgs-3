From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Fri, 29 May 2020 13:13:30 +0000
Message-ID: <88432.rc432473380@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r432473380
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -210,6 +242,25 @@ in {
> [...]
> +    systemd.sockets.minecraft-server = {
> +      description = "Minecraft stdin fifo file";
> +      socketConfig = {
> +        ListenFIFO = cfg.standardInputFifo;
> +        SocketUser = "minecraft";
> +        SocketGroup = "minecraft";
> +        SocketMode = "0660";
> +        DirectoryMode = "0750";

Seems like the root user owns the directory, meaning this makes other users unable to access it. The default of `0755` should work, so this can be removed.
