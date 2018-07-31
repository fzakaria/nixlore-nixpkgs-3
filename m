From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 00:12:06 +0000
Message-ID: <44217.rc206360889@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206351503@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206360889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    gobjectIntrospection
> +    meson
> +    ninja
> +    pkgconfig
> +
> +    appstream-glib
> +    desktop-file-utils
> +  ];

> I mean, maybe we should be, but the other PR didn't either.

Yes, if there are tests, we should try to enable them.

> I didn't think it was particularly important since it's only documentation for gnome-builder's plugin API, but I guess that's worth having.

Yup, offline docs are useful for devhelp (if we figure out why it does not work).

> Should we have multiple outputs for this package? I can see value in some combination of 'lib', 'dev', and 'devdoc'...

`out` and `doc`/`devdoc` make sense for apps. `lib` and `dev` only if the package contains a library that is expected to be a dependency of other packages.
