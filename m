From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: make GTK depend on gsettings_desktop_schemas
Date: Tue, 21 Nov 2017 11:56:09 +0000
Message-ID: <31891.rc152253327@nixpkgs.nixlore.dev>
In-Reply-To: <31891.r78085411@nixpkgs.nixlore.dev>
References: <31891@nixpkgs.nixlore.dev> <31891.r78085411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31891#discussion_r152253327
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -168,7 +168,7 @@ in stdenv.mkDerivation rec {
>        ln -s $out/lib/libreoffice/program/$a $out/bin/$a
>        wrapProgram "$out/bin/$a" \
>           --prefix XDG_DATA_DIRS : \
> -         "$out/share:$GSETTINGS_SCHEMAS_PATH" \
> +         "$out/share" \

This is already part of `wrapGAppsHook`: https://github.com/NixOS/nixpkgs/blob/73746502d80878780a771a3d8d56fed071016ca4/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L29-L31
