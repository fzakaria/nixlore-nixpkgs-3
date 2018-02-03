From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Sat, 03 Feb 2018 03:02:23 +0000
Message-ID: <34546.rc165802859@nixpkgs.nixlore.dev>
In-Reply-To: <34546.patch.197d9a8d901e@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.patch.197d9a8d901e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165802859
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/granite/default.nix b/pkgs/development/libraries/granite/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +    sha256 = "15l8z1jkqhvappnr8jww27lfy3dwqybgsxk5iccyvnvzpjdh2s0h";
>    };
> +
>    cmakeFlags = "-DINTROSPECTION_GIRDIR=share/gir-1.0/ -DINTROSPECTION_TYPELIBDIR=lib/girepository-1.0";
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [perl cmake vala gobjectIntrospection glib gtk3 gnome3.libgee gettext];
> +  nativeBuildInputs = [ vala pkgconfig cmake perl ];
> +  buildInputs = [ gobjectIntrospection glib gtk3 gnome3.libgee gettext ];

`gettext` and `gobjectIntrospection` are only needed during build.
