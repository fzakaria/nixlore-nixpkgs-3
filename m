From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 12:33:49 +0000
Message-ID: <49431.rc229286997@nixpkgs.nixlore.dev>
In-Reply-To: <49431.patch.7cbf1e764816@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev> <49431.patch.7cbf1e764816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#discussion_r229286997
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/regextester/default.nix b/pkgs/applications/misc/regextester/default.nix
> @@ -3,47 +3,51 @@
> [...]
> +    gtk3
> +    gnome3.defaultIconTheme
>      gnome3.libgee
> +    gsettings-desktop-schemas
>    ];
>  
> +  postInstall = ''
> +    ${gnome3.glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas

`gnome3.glib.dev` -> `glib.dev`

Also usually a post install script [like this](https://github.com/lainsce/quilter/blob/master/meson/post_install.py#L9) does this.
