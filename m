From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 18 Mar 2019 21:22:09 +0000
Message-ID: <57027.rc266647176@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc266478398@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc266478398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r266647176
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix b/pkgs/desktops/gnome-3/misc/gnome-tweaks/default.nix
> @@ -5,13 +5,13 @@
>  
>  let
>    pname = "gnome-tweaks";

I'm pretty sure that it would have to be in `buildInputs`, because they're looked up in `$XDG_DATA_DIRS/sounds`. 
But I don't think gnome-tweaks needs this directly?

If that's so, then maybe it would need to be in `environment.systemPackages`.
