From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 10:12:17 +0000
Message-ID: <33270.rc159152606@nixpkgs.nixlore.dev>
In-Reply-To: <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159152606
X-GitHub-Login: FRidh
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

`libpeas` is not marked as a Python module, so it won't be added to the `pythonPath`. Packages that provide bindings should be added to `python-packages.nix` and use `toPythonModule` function.
