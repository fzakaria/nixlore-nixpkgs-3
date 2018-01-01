From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 16:18:39 +0000
Message-ID: <33270.rc159158886@nixpkgs.nixlore.dev>
In-Reply-To: <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.patch.af1acce1b327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159158886
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix b/pkgs/desktops/gnome-3/devtools/gnome-builder/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +       -i src/plugins/clang/meson.build
> +  '';
> +
> +  DESTDIR="/";
> +
> +  pythonPath = with python3Packages; makePythonPath [ pygobject3 ];
> +  preFixup = ''
> +    glib-compile-schemas $out/share/glib-2.0/schemas

If you move this to `postInstall`, [glib setup hook](https://github.com/NixOS/nixpkgs/blob/5c66d653a267ecbddcc0e7d0025564006105dc51/pkgs/development/libraries/glib/setup-hook.sh) will take care of setting `GSETTINGS_SCHEMAS_PATH`.
