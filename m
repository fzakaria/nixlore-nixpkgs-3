From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Thu, 02 Aug 2018 21:22:17 +0000
Message-ID: <43792.rc207378639@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207378639
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -47,16 +77,40 @@ in with lib; {
>    };
>  
>    config = mkIf cfg.enable {
> +    security.sudo.enable = cfg.enable == true;
> +    services.postgresql.enable = cfg.enable == true;
> +
> +    services.hydron.passwordFile = mkDefault (toString (pkgs.writeTextFile {

You can use the shorter `pkgs.writeText "hydron-password-file" cfg.password`. Also `toString` shouldn't be needed.
