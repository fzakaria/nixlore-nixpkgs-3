From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Sun, 03 Feb 2019 01:28:36 +0000
Message-ID: <45412.rc253284107@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r253284107
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -57,17 +175,60 @@ in
> [...]
> +    networking.firewall = mkIf cfg.openFirewall (if cfg.declarative then {
> +      allowedUDPPorts = [ serverPort ];
> +      allowedTCPPorts = [ serverPort ]
> +        ++ optional (! isNull queryPort) queryPort
> +        ++ optional (! isNull rconPort) rconPort;
> +    } else {
> +      allowedUDPPorts = [ defaultServerPort ];
> +      allowedTCPPorts = [ defaultServerPort ];

This is needed for it to be backwards compatible. I'd rather not break people's configs if possible.
