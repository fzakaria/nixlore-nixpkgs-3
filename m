From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Thu, 28 May 2020 16:00:53 +0000
Message-ID: <88432.rc431949276@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r431949276
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,32 @@ in {
>            + "-XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";
>          description = "JVM options for the Minecraft server.";
>        };
> +
> +      fifo = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "/run/mincraft/stdin";

I'd say let's just always enable this, there's no harm to it. So this means removing the `null` case and specifying this example as a default.
