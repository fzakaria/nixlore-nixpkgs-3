From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server: 1.12.2 -> 1.13.2 + service refactor
Date: Tue, 13 Nov 2018 22:50:25 +0000
Message-ID: <45412.rc233253841@nixpkgs.nixlore.dev>
In-Reply-To: <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
References: <45412@nixpkgs.nixlore.dev> <45412.patch.58c89ec26a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45412#discussion_r233253841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
> @@ -59,15 +124,35 @@ in
> [...]
> +      allowedUDPPorts = [ mergedServerProperties.server-port ];
> +      allowedTCPPorts = [ mergedServerProperties.server-port ]
> +      ++ lib.optional mergedServerProperties.enable-query [ mergedServerProperties."query.port" ]
> +      ++ lib.optional mergedServerProperties.enable-rcon [ mergedServerProperties."rcon.port" ];
>      };
> +
> +    assertions = [
> +      { assertion = cfg.eula == true;

Same as just `assertion = cfg.eula`
