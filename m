From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glib: add getSchemaPath, makeSchemaPath
Date: Tue, 27 Aug 2019 18:16:32 +0000
Message-ID: <67488.rc318226203@nixpkgs.nixlore.dev>
In-Reply-To: <67488.rc318034838@nixpkgs.nixlore.dev>
References: <67488@nixpkgs.nixlore.dev> <67488.rc318034838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67488#discussion_r318226203
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gpaste/default.nix b/pkgs/desktops/gnome-3/misc/gpaste/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace src/gnome-shell/prefs.js \
>        --subst-var-by typelibPath "${placeholder "out"}/lib/girepository-1.0"
>      substituteInPlace src/libgpaste/settings/gpaste-settings.c \
> -      --subst-var-by gschemasCompiled "${placeholder "out"}/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas"
> +      --subst-var-by gschemasCompiled ${glib.makeSchemaPath "$out" "${pname}-${version}"}

I can revert it back to placeholder. I do think it's a little strange to use it in the phases though.
