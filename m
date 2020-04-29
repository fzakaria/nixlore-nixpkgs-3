From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: optionally wrap mediaplayer.py
Date: Wed, 29 Apr 2020 17:48:02 +0000
Message-ID: <85507.rc417499340@nixpkgs.nixlore.dev>
In-Reply-To: <85507@nixpkgs.nixlore.dev>
References: <85507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85507#discussion_r417499340
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -21,6 +22,11 @@
>  
>      nativeBuildInputs = [
>        meson ninja pkgconfig scdoc wrapGAppsHook cmake
> +    ] ++ stdenv.lib.optional withMediaPlayer playerctl;
> +
> +    propagatedBuildInputs = stdenv.lib.optionals withMediaPlayer [
> +      gobject-introspection

this should be `native`, and you'll need to set `strictDeps = false;` for it's setup hook to work properly.
