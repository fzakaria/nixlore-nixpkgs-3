From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Sun, 12 Jan 2020 12:57:04 +0000
Message-ID: <77532.rc365581336@nixpkgs.nixlore.dev>
In-Reply-To: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r365581336
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -5,6 +5,8 @@ with lib;
>  let
>    cfg = config.services.roundcube;
>    fpm = config.services.phpfpm.pools.roundcube;
> +  localDB = cfg.database.host == "localhost";

I usually add a `createLocally` option to make it explicit the sysadmin wants us to provision a database and allow opt out in the scenario that they have taken care of it already, but in no way is that mandatory... just my preference.
