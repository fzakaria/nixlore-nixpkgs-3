From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Fri, 03 Aug 2018 15:07:26 +0000
Message-ID: <43792.rc207575565@nixpkgs.nixlore.dev>
In-Reply-To: <43792.rc207562944@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.rc207562944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207575565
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

Looks like string interpolation fixed my problem with the last `}` being tabbed.
