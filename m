From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 4.7 -> 5.4
Date: Wed, 05 Oct 2016 12:07:02 +0000
Message-ID: <19233.rc81957565@nixpkgs.nixlore.dev>
In-Reply-To: <19233.rc81954224@nixpkgs.nixlore.dev>
References: <19233@nixpkgs.nixlore.dev> <19233.rc81954224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19233#discussion_r81957565
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11893,14 +11893,19 @@ in
> [...]
> -  ardour4 =  callPackage ../applications/audio/ardour {
> +  ardour4 =  callPackage ../applications/audio/ardour/ardour4.nix {
> +    inherit (gnome2) libgnomecanvas libgnomecanvasmm;
> +    inherit (vamp) vampSDK;
> +  };
> +
> +  ardour5 =  callPackage ../applications/audio/ardour {
>      inherit (gnome2) libgnomecanvas libgnomecanvasmm;

`libgnomecanvas` and `libgnomecanvasmm` are only available from `gnome2`, as it seems like [they were deprecated in gnome3](https://developer.gnome.org/libgnomecanvas/).
