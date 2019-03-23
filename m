From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init: statik, Update: easyjson, quicktemplate, nodePackages: meguca, meguca, hydron
Date: Sat, 23 Mar 2019 16:08:44 +0000
Message-ID: <57527.rc268399890@nixpkgs.nixlore.dev>
In-Reply-To: <57527.patch.40d7079f791a@nixpkgs.nixlore.dev>
References: <57527@nixpkgs.nixlore.dev> <57527.patch.40d7079f791a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57527#discussion_r268399890
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -86,11 +86,19 @@ in with lib; {
> [...]
> +      description = "Videos that will be symlinked into www/videos.";
> +    };
>    };
>  
>    config = mkIf cfg.enable {
>      security.sudo.enable = cfg.enable;
>      services.postgresql.enable = cfg.enable;
> +    services.postgresql.package = pkgs.postgresql_11;

Why?
github page says:
> Runtime dependencies
> PostgresSQL >= 10.0
