From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 15:43:14 +0000
Message-ID: <74332.rc351846372@nixpkgs.nixlore.dev>
In-Reply-To: <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.patch.f5257359d879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351846372
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/default.nix b/pkgs/applications/graphics/akira/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  patches = [ ./meson-post-install.patch ];
> +
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas --strict $out/share/glib-2.0/schemas
> +    ${gtk3.out}/bin/gtk-update-icon-cache -qtf $out/share/icons/hicolor
> +    ${desktop-file-utils.out}/bin/update-desktop-database $out/share/applications
> +  '';

won't be needed when using the post-install script.
