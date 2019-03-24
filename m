From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init: statik, Update: easyjson, quicktemplate, nodePackages: meguca, meguca, hydron
Date: Sun, 24 Mar 2019 04:46:57 +0000
Message-ID: <57527.rc268418233@nixpkgs.nixlore.dev>
In-Reply-To: <57527.rc268399890@nixpkgs.nixlore.dev>
References: <57527@nixpkgs.nixlore.dev> <57527.rc268399890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57527#discussion_r268418233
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

Okay. Sorry, my bad, I did not realize we are using 9.6 by default:
https://github.com/NixOS/nixpkgs/blob/6f95ac3588597a2d165f09b77dc2e607c1f286b9/nixos/modules/services/databases/postgresql.nix#L170-L172
This is fine then.
