From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: add xsetroot and alsaUtils as runtime deps
Date: Mon, 11 Jun 2018 00:59:15 +0000
Message-ID: <41815.rc194276354@nixpkgs.nixlore.dev>
In-Reply-To: <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
References: <41815@nixpkgs.nixlore.dev> <41815.patch.4d486949019b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41815#discussion_r194276354
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -15,11 +20,17 @@ rustPlatform.buildRustPackage rec {
>      dbus
>      gdk_pixbuf
>      libnotify
> +    makeWrapper
>      pkgconfig

while we are at it lets move `pkgconfig` to `nativeBuildInputs`, also `makeWrapper` should be a `nativeBuildInput`.
