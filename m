From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Mon, 07 Jan 2019 03:26:44 +0000
Message-ID: <53532.rc245542330@nixpkgs.nixlore.dev>
In-Reply-To: <53532.patch.a099d3891c99@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev> <53532.patch.a099d3891c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#discussion_r245542330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/default.nix b/pkgs/applications/misc/tilix/default.nix
> @@ -1,33 +1,33 @@
> [...]
> +    patchShebangs meson_post_install.py
>    '';
>  
>    postInstall = with gnome3; ''
> -    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> -
>      wrapProgram $out/bin/tilix \
>        --prefix LD_LIBRARY_PATH ":" "${libsecret}/lib"

Maebe use `gappsWrapperArgs`?
