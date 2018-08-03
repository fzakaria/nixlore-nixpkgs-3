From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Fri, 03 Aug 2018 14:43:43 +0000
Message-ID: <43792.rc207567741@nixpkgs.nixlore.dev>
In-Reply-To: <43792.rc207562944@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.rc207562944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207567741
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -43,9 +44,24 @@ in with lib; {
> [...]
> +          "connection": "user=hydron password='' + cfg.password + " " + ''dbname=hydron sslmode=disable"
> +      '' + "}";
> +      
> +      defaultText = ''
> +        {
> +          "driver": "postgres",
> +          "connection": "user=hydron password='' + cfg.password + " " + ''dbname=hydron sslmode=disable"
> +      '' + "}";

db_conf.json is a json string, so I'd rather just put the string directly, and we avoid a lot of cruft this way.
The weird quotes are just to make it look pretty on-disk, since for some reason the last `}` keeps it's tabbing and doesn't strip white space.
