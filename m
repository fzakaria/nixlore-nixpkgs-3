From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sat, 08 Sep 2018 18:33:51 +0000
Message-ID: <46365.rc216137664@nixpkgs.nixlore.dev>
In-Reply-To: <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.patch.0f760506be44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216137664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quilter/default.nix b/pkgs/applications/editors/quilter/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gtk3
> +    gtksourceview
> +    gtkspell3
> +    webkitgtk
> +    gnome3.libgee
> +  ];
> +
> +  LIBRARY_PATH = stdenv.lib.makeLibraryPath [ discount ];

This is a bug in the project, `find_library` expects the library name without the `lib` prefix [here](https://github.com/lainsce/quilter/blob/5ecc3e400e6870ccba5c629ce91c9c9f7851de53/meson.build#L42).
