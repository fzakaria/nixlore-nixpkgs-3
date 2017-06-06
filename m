From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: init at 1.5.8
Date: Tue, 06 Jun 2017 12:44:26 +0000
Message-ID: <26349.rc120347581@nixpkgs.nixlore.dev>
In-Reply-To: <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
References: <26349@nixpkgs.nixlore.dev> <26349.patch.54b23e605c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26349#discussion_r120347581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/default.nix b/pkgs/applications/misc/tilix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  postInstall = with gnome3; ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
> +
> +  ldLibraryPath = stdenv.lib.makeLibraryPath (gtkd.ldLibraries ++ [ libsecret ]);

if you need this temporarily, use a `let ... in` expression instead
