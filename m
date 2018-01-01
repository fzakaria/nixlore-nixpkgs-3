From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 11:17:13 +0000
Message-ID: <33270.rc159153621@nixpkgs.nixlore.dev>
In-Reply-To: <33270.rc159152606@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.rc159152606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159153621
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix b/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, webkitgtk
> +, wrapGAppsHook
> +, ...}:
> +
> +let
> +  version = "3.27.2";
> +  name = "gnome-builder-${version}";
> +  pythonPath = with python3Packages; python3Packages.makePythonPath [ libpeas pygobject3 ];

`libpeas` doesn't seem to actually provide any `.py` files. It is just a shared lib that supports loading python addons.
