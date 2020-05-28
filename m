From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Thu, 28 May 2020 21:31:52 +0000
Message-ID: <88432.rc432135998@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r432135998
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,29 @@ in {
> [...]
> +        example = ''
> +           echo "say This server is stopping in 3.."
> +           sleep 1
> +           echo "say 2.."
> +           sleep 1
> +           echo "say 1.."
> +           sleep 1
> +        '';

Needs a description too, how about
```nix
''
  Bash commands to execute before stopping the server. Standard output
  is piped to the Minecraft server, allowing you to execute server commands
  with <command>echo "say Hello from the server"</command>.
''
```
