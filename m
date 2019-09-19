From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 0.9.1 -> 0.10.0
Date: Thu, 19 Sep 2019 18:01:34 +0000
Message-ID: <68278.rc326309704@nixpkgs.nixlore.dev>
In-Reply-To: <68278.patch.45a33da8873b@nixpkgs.nixlore.dev>
References: <68278@nixpkgs.nixlore.dev> <68278.patch.45a33da8873b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68278#discussion_r326309704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20645,7 +20645,7 @@ in
>    syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
>  
>    syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray { };
> -  syncthingtray-minumal = libsForQt5.callPackage ../applications/misc/syncthingtray {
> +  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray {

when was this attribute added? If it's in 19.09 like this we need to backport a change.
And I guess setup an alias, which is unfortunate if anyone has that in their config.
