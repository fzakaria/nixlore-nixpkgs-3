From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnotify: 0.7.7 -> 0.7.8
Date: Mon, 08 Apr 2019 10:18:07 +0000
Message-ID: <59074.rc272976217@nixpkgs.nixlore.dev>
In-Reply-To: <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
References: <59074@nixpkgs.nixlore.dev> <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59074#discussion_r272976217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -1,20 +1,18 @@
> [...]
>  
> -  # disable tests as we don't need to depend on gtk+(2/3)
> -  configureFlags = [ "--disable-tests" ];
> +  mesonFlags = [ "-Dtests=false" "-Ddocbook_docs=disabled" "-Dgtk_doc=false" ];
>  
> -  nativeBuildInputs = [ pkgconfig autoreconfHook gobject-introspection ];
> +  nativeBuildInputs = [ meson ninja pkgconfig gobject-introspection ];
>    buildInputs = [ glib gdk_pixbuf ];

As per https://github.com/NixOS/nixpkgs/issues/36150:

```suggestion

  passthru = {
    updateScript = gnome3.updateScript {
      packageName = pname;
      versionPolicy = "none";
    };
  };

```
