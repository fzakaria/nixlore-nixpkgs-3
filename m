From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 13:52:42 +0000
Message-ID: <31872.rc155781845@nixpkgs.nixlore.dev>
In-Reply-To: <31872.rc155687825@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev> <31872.rc155687825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#discussion_r155781845
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
> @@ -0,0 +1,129 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.extraUsers = optionalAttrs (cfg.user == "shiny") (singleton {
> +      name = cfg.user;
> +      uid = config.ids.uids.shiny;
> +      group = cfg.user;
> +      description = "Shiny Server user";
> +    });
> +    users.extraGroups = optionalAttrs (cfg.user == "shiny") (singleton {

Interesting. Changed it and it looks like what you expect now:

nix-repl> :a (import ./nixos/default.nix { configuration = { config.services.shiny-server.enable = true; }; })
Added 5 variables.

nix-repl> config.users.users.shiny 
{ _module = { ... }; createHome = false; cryptHomeLuks = null; description = "Shiny Server user"; extraGroups = [ ... ]; group = "shiny"; hashedPassword = null; home = "/var/empty"; initialHashedPassword = null; initialPassword = null; isNormalUser = false; isSystemUser = false; name = "shiny"; openssh = { ... }; packages = [ ... ]; password = null; passwordFile = null; shell = «derivation /nix/store/v5qiscz1ypclkak40awlr50a01bzwdjm-shadow-4.5.drv»; subGidRanges = [ ... ]; subUidRanges = [ ... ]; uid = 285; useDefaultShell = false; }
