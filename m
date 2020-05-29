From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Fri, 29 May 2020 13:19:25 +0000
Message-ID: <88432.rc432476808@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r432476808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,34 @@ in {
>            + "-XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";
>          description = "JVM options for the Minecraft server.";
>        };
> +
> +      standardInputFifo = mkOption {
> +        type = types.str;
> +        default = "/run/mincraft/stdin";

Typo mincraft -> minecraft
