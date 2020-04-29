From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: optionally wrap mediaplayer.py
Date: Wed, 29 Apr 2020 17:48:51 +0000
Message-ID: <85507.rc417499876@nixpkgs.nixlore.dev>
In-Reply-To: <85507@nixpkgs.nixlore.dev>
References: <85507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85507#discussion_r417499876
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -21,6 +22,11 @@
> [...]
> +    ] ++ stdenv.lib.optional withMediaPlayer playerctl;
> +
> +    propagatedBuildInputs = stdenv.lib.optionals withMediaPlayer [
> +      gobject-introspection
> +      python38Packages.pygobject3
>      ];
>  
>      buildInputs = with stdenv.lib;

you need to conditionally add `glib` because it uses it via gobject-introspection https://github.com/Alexays/Waybar/blob/master/resources/custom_modules/mediaplayer.py#L9

not sure where the playerctl module comes from
