From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Thu, 28 May 2020 16:10:02 +0000
Message-ID: <88432.rc431955124@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r431955124
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,32 @@ in {
> [...]
>          description = "JVM options for the Minecraft server.";
>        };
> +
> +      fifo = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "/run/mincraft/stdin";
> +        description = "create a FiFo device to send commands to the minecraft process";

How about
```nix
''
  The path to a FIFO for sending commands to standard input of the
  Minecraft server process. E.g. this can be used to op players with
  <command>echo "op Steve" > ''${standardInputFifo}</command>.
''
```
