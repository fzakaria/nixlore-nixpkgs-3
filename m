From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Fri, 29 May 2020 13:19:57 +0000
Message-ID: <88432.rc432477085@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r432477085
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,34 @@ in {
> [...]
> +
> +      standardInputFifo = mkOption {
> +        type = types.str;
> +        default = "/run/mincraft/stdin";
> +        description = ''
> +          The path to a FIFO for sending commands to standard input of the
> +          Minecraft server process. E.g. this can be used to op players with
> +          <command>echo "op Steve" > ''${standardInputFifo}</command>.

Let's also add `"Note that only users in the <literal>minecraft</literal> group can run such commands."`
