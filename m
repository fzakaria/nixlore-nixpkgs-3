From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minecraft-server: add fifo controll and stop warning
Date: Thu, 28 May 2020 16:17:21 +0000
Message-ID: <88432.rc431960694@nixpkgs.nixlore.dev>
In-Reply-To: <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
References: <88432@nixpkgs.nixlore.dev> <88432.patch.220c91cefc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88432#discussion_r431960694
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -158,6 +158,32 @@ in {
> [...]
> +
> +      warn.stopMessage = mkOption {
> +        type = types.listOf types.str;
> +        default = [ "The server is going to stop" "3" "2" "1" ];
> +        description = ''
> +          Send a stop warning to users on the server, when stoping the systemd service.
> +          Only ha an effect when <option>services.minecraft-server.fifo</option> is not
> +          <literal>null</literal>.

With the fifo not being optional, this should probably become optional now, defaulting to not being enabled.

I suggest redoing these options like this though: Have a single option called `stopCommands` of type `types.nullOr types.lines`, which represents a bash script whose stdout is piped to the Fifo. By default it would be `null`, and the example could be
```nix
''
  echo "say This server is stopping in 3.."
  sleep 1
  echo "say 2.."
  sleep 1
  echo "say 1.."
  sleep 1
''
```

With this, the functionality can be expressed with a single option, while it can then also be used to do more complicated shutdown behaviors.
