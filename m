From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Mon, 21 Jan 2019 03:17:42 +0000
Message-ID: <53695.rc249315858@nixpkgs.nixlore.dev>
In-Reply-To: <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249315858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-screensaver/default.nix b/pkgs/desktops/gnome-3/misc/gnome-screensaver/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +, intltool
> +, pam
> +, systemd
> +, wrapGAppsHook
> +}:
> +
> +let
> +  pname = "gnome-screensaver";

Can you move these inside the derivation attrset and get rid of the `name` attribute?
