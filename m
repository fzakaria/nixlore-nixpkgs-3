From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 00:24:26 +0000
Message-ID: <44217.rc206362707@nixpkgs.nixlore.dev>
In-Reply-To: <44217.rc206351503@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev> <44217.rc206351503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#discussion_r206362707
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

> Validating the appstream files requires connecting to the internet

Weird, it really should not. We have plenty of other apps that validate appstream files without any issues.

> I'm confused because gnome3.vte is already in `buildInputs`, and according to the test suite's dump of the environment for failing tests, `GI_TYPELIB_PATH` lists several other packages that are in `buildInputs`.

Maybe it is some env clean-up again. Could you push the changes, I would like to take a look.
