From: "firmero" <firmero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.gtile: init at 34
Date: Sat, 02 May 2020 23:27:23 +0000
Message-ID: <86451.rc419020973@nixpkgs.nixlore.dev>
In-Reply-To: <86451.rc419019607@nixpkgs.nixlore.dev>
References: <86451@nixpkgs.nixlore.dev> <86451.rc419019607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86451#discussion_r419020973
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/gtile/default.nix b/pkgs/desktops/gnome-3/extensions/gtile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "gTile";
> +    rev = "V${version}";
> +    sha256 = "1yka4acmrykh4vdd89yvn6yv89c6q16r72lgi3j48my3jghwjiwp";
> +  };
> +
> +  uuid = "gTile@vibou";
> +
> +  nativeBuildInputs = [ glib ];

yeah, is see, glib is used only in `${glib.makeSchemaPath}` expression and there is no internal usage of glib (e.g.  glib-compile-schemas usage while Makefile target producing).
