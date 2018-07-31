From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 00:03:01 +0000
Message-ID: <44217.rc206359553@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206351503@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206359553
X-GitHub-Login: jameysharp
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

Oh, I see. But appstream-glib and desktop-file-utils are only used in tests, and with `doCheck` unspecified, we aren't actually running the tests, are we? I mean, maybe we should be, but the other PR didn't either. I'm going to try a build with `doCheck = true`...

Hmm, turns out desktop-file-utils is actually required by `build-aux/meson/post_install.py` as well, so I definitely can't remove that.

Anyway, I'm turning on the documentation building too. I didn't think it was particularly important since it's only documentation for gnome-builder's plugin API, but I guess that's worth having.

Should we have multiple outputs for this package? I can see value in some combination of 'lib', 'dev', and 'devdoc'...
