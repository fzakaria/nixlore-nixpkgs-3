From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/redmine: replace imagemagickBig with imagemagick" (#57078)
Date: Mon, 11 Mar 2019 17:29:19 +0000
Message-ID: <57371.rc264344781@nixpkgs.nixlore.dev>
In-Reply-To: <57371.patch.159c018c7ade@nixpkgs.nixlore.dev>
References: <57371@nixpkgs.nixlore.dev> <57371.patch.159c018c7ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57371#discussion_r264344781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -266,7 +266,7 @@ in
>        environment.REDMINE_LANG = "en";
>        environment.SCHEMA = "${cfg.stateDir}/cache/schema.db";
>        path = with pkgs; [
> -        imagemagick
> +        imagemagickBig

Does redmine use features that are only available in `imagemagickBig`?
