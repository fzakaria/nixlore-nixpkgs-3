From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Mon, 21 Jan 2019 09:27:37 +0000
Message-ID: <53695.rc249374604@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc249315858@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc249315858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249374604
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

We were doing that before https://github.com/NixOS/nixpkgs/pull/49398 was merged, I am slowly converting GNOME to the new format. You can still refer to `pname` from `updateScript` since the attribute set is recursive.
