From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Thu, 28 May 2020 16:19:58 +0000
Message-ID: <88432.rc431962470@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r431962470
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -210,6 +239,21 @@ in {
> [...]
> +      ) cfg.warn.stopMessage}
> +    '';
> +    };
> +
> +    systemd.sockets.minecraft-server = mkIf (cfg.fifo != null) {
> +      description = "Minecraft stdin fifo file";
> +      socketConfig.ListenFIFO = cfg.fifo;
> +      wantedBy = [ "sockets.target" ];

This FIFO should be changed to have minecraft's user and group with mode 0660 (only writable by user and group). This means people will have to add themselves to the minecraft group to be allowed to send commands to it. See the `SocketUser`, `SocketGroup` and `SocketMode` systemd options for doing this.
