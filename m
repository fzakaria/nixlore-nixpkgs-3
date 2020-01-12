From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Sun, 12 Jan 2020 13:04:52 +0000
Message-ID: <77532.rc365581806@nixpkgs.nixlore.dev>
In-Reply-To: <77532.rc365581336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.rc365581336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r365581806
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -5,6 +5,8 @@ with lib;
>  let
>    cfg = config.services.roundcube;
>    fpm = config.services.phpfpm.pools.roundcube;
> +  localDB = cfg.database.host == "localhost";

if you want localhost but create yourself I guess you can use 127.0.0.1...
