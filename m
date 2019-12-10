From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:27:41 +0000
Message-ID: <53843.rc356286402@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356286402
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -297,16 +250,50 @@ in
> [...]
> +            if defaultDmWm != null then
> +              defaultDmWm
> +            else if defaultPackage != null then
> +              defaultPackage
> +            else
> +              throw "No desktop session packages installed";
> +        example = "gnome";
> +        description = "Default graphical session (only effective for LightDM and SDDM).";

This is no longer valid because we have the little script in gdm.
