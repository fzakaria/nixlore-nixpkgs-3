From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mindustry: init
Date: Sat, 09 May 2020 09:29:35 +0000
Message-ID: <85634.rc422474817@nixpkgs.nixlore.dev>
In-Reply-To: <85634.rc422444881@nixpkgs.nixlore.dev>
References: <85634@nixpkgs.nixlore.dev> <85634.rc422444881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634#discussion_r422474817
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/mindustry.nix b/nixos/modules/services/games/mindustry.nix
> @@ -0,0 +1,115 @@
> [...]
> +  serverCommands = cfg.extraCommands ++ serverConfigCommands
> +    ++ [ "host ${cfg.game-map} ${cfg.game-mode}" ];
> +  stateDir = "/var/lib/${cfg.stateDirName}";
> +in {
> +  options = {
> +    services.mindustry = {
> +      enable = mkEnableOption name;
> +      package = mkOption {

Yes, there's the version whitelist override, which is a compile-time option
