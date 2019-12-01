From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.11.0 -> 3.13.0
Date: Sun, 01 Dec 2019 12:51:52 +0000
Message-ID: <74319.rc352342629@nixpkgs.nixlore.dev>
In-Reply-To: <74319.rc352211342@nixpkgs.nixlore.dev>
References: <74319@nixpkgs.nixlore.dev> <74319.rc352211342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74319#discussion_r352342629
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -136,7 +136,7 @@ in {
>          UMask = "0007";
>          # TODO: might get renamed to MATOMO_USER_PATH in future versions
>          # chown + chmod in preStart needs root
> -        PermissionsStartOnly = true;
> +        StateDirectory = "matomo";

Looks to me like root is potentially required, but unable to determine without looking at previous module. Depends on whether or not you have a `/var/lib/piwik` folder.

This is the sorta thing `stateVersion` is for, I guess. Generally we shouldn't do things like this and leave it up to the user if a user name or folder name is really bugging them that much... :man_shrugging:
