From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Tue, 25 Sep 2018 12:22:40 +0000
Message-ID: <47159.rc220169244@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r220169244
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -252,10 +252,10 @@ in {
>            occInstallCmd = (let
>              c = cfg.config;
>              adminpass = if c.adminpass == null
> -              then ''$(cat "${builtins.toString c.adminpassFile}")''
> +              then ''$(<"${builtins.toString c.adminpassFile}")''
>                else ''"${builtins.toString c.adminpass}"'';
>              dbpass = if c.dbpass == null
> -              then ''$(cat "${builtins.toString c.dbpassFile}")''

meow.
