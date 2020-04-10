From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: init at 2.0.0
Date: Fri, 10 Apr 2020 15:40:39 +0000
Message-ID: <84898.rc406814335@nixpkgs.nixlore.dev>
In-Reply-To: <84898.rc406812683@nixpkgs.nixlore.dev>
References: <84898@nixpkgs.nixlore.dev> <84898.rc406812683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84898#discussion_r406814335
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jitsi-meet-electron/default.nix b/pkgs/applications/networking/instant-messengers/jitsi-meet-electron/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, lib
> +, fetchurl
> +, makeWrapper
> +, electron_8
> +, dpkg
> +, gtk3
> +, glib
> +, gsettings-desktop-schemas

actually, now that I think of it `electron` should be wrapped and creating a wrapper with wrapGAppsHook should be uneeded (the electron binary should be wrapped the same way afterall)

It seems it's being wrapped in the wrong phase https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/generic.nix#L61
