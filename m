From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix locally created database
Date: Sat, 15 Jun 2019 11:04:46 +0000
Message-ID: <56889.rc294043549@nixpkgs.nixlore.dev>
In-Reply-To: <56889.patch.681f59ae9d61@nixpkgs.nixlore.dev>
References: <56889@nixpkgs.nixlore.dev> <56889.patch.681f59ae9d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56889#discussion_r294043549
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -49,7 +49,7 @@ let
>      # Database
>      ZM_DB_TYPE=mysql
>      ZM_DB_HOST=${cfg.database.host}
> -    ZM_DB_NAME=${cfg.database.name}
> +    ZM_DB_NAME=${if cfg.database.createLocally then user else cfg.database.username}

Why? Why would you want a different user when having zoneminder create the database?
