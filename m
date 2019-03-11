From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/redmine: replace imagemagickBig with imagemagick" (#57078)
Date: Mon, 11 Mar 2019 17:58:24 +0000
Message-ID: <57371.rc264357411@nixpkgs.nixlore.dev>
In-Reply-To: <57371.rc264344781@nixpkgs.nixlore.dev>
References: <57371@nixpkgs.nixlore.dev> <57371.rc264344781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57371#discussion_r264357411
X-GitHub-Login: erikarvstedt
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

Sorry. My earlier research convinced me that this was the case, but further googling revealed that all Redmine plugins that use ghostscript expect `gs` to be in PATH. For these cases this fix has no effects. 
I'm closing this now.
