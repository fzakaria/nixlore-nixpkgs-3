From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Tue, 03 Sep 2019 01:31:50 +0000
Message-ID: <67957.rc320065015@nixpkgs.nixlore.dev>
In-Reply-To: <67957.patch.0aa934aa2daa@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev> <67957.patch.0aa934aa2daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#discussion_r320065015
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -13,28 +29,47 @@ stdenv.mkDerivation rec {
> [...]
>        sha256 = "0axfvb6j7gcys6fkwi9dkn006imhvm3kqr83gpwban8419n0q5v1";
> -    });
> +    })
> +  ];
> +
> +  postFixup = ''
> +    # config_gnome3 uses the helper to find GNOME proxy settings
> +    wrapProgram $out/libexec/pxgsettings --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}"

We can use `glib.getSchemaPath`?
