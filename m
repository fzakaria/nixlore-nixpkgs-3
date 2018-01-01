From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 14:34:14 +0000
Message-ID: <33270.rc159157016@nixpkgs.nixlore.dev>
In-Reply-To: <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159157016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix b/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +, vala
> +, vte
> +, webkitgtk
> +, wrapGAppsHook
> +, ...}:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.27.2";

Versions with odd minor version number are unstable. https://developer.gnome.org/programming-guidelines/stable/versioning.html.en#stable-unstable-versions Unless the stable version is broken, it is preferred.
