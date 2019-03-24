From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init: statik, Update: easyjson, quicktemplate, nodePackages: meguca, meguca, hydron
Date: Sun, 24 Mar 2019 03:31:12 +0000
Message-ID: <57527.rc268417104@nixpkgs.nixlore.dev>
In-Reply-To: <57527.rc268399890@nixpkgs.nixlore.dev>
References: <57527@nixpkgs.nixlore.dev> <57527.rc268399890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57527#discussion_r268417104
X-GitHub-Login: ghost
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

I don't think that was my intention, but in that case, wouldn't making the default version 10 be effectively the same thing?
The problem is, if it isn't at least version 10, then meguca won't function.
