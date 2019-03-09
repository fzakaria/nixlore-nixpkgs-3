From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix locally created database
Date: Sat, 09 Mar 2019 11:08:00 +0000
Message-ID: <56889.rc263995422@nixpkgs.nixlore.dev>
In-Reply-To: <56889.patch.681f59ae9d61@nixpkgs.nixlore.dev>
References: <56889@nixpkgs.nixlore.dev> <56889.patch.681f59ae9d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56889#discussion_r263995422
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
> @@ -49,7 +49,7 @@ let
>      # Database
>      ZM_DB_TYPE=mysql
>      ZM_DB_HOST=${cfg.database.host}
> -    ZM_DB_NAME=${cfg.database.name}
> +    ZM_DB_NAME=${if cfg.database.createLocally user else cfg.database.name}

There is syntax problem here - `then` is missing. I guess this particular change wasn't tested somehow.
