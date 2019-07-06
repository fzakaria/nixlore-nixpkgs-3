From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gtk3: 3.24.8 -> 3.24.10, meson!
Date: Sat, 06 Jul 2019 22:39:58 +0000
Message-ID: <63874.rc300844109@nixpkgs.nixlore.dev>
In-Reply-To: <63874.patch.91374d71eeb6@nixpkgs.nixlore.dev>
References: <63874@nixpkgs.nixlore.dev> <63874.patch.91374d71eeb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63874#discussion_r300844109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk+/3.x.nix b/pkgs/development/libraries/gtk+/3.x.nix
> @@ -86,16 +157,29 @@ stdenv.mkDerivation rec {
> [...]
> +    moveToOutput share/applications "$dev"
> +    moveToOutput share/gsettings-schemas "$dev"
> +
> +    demos=(gtk3-demo gtk3-demo-application gtk3-icon-browser gtk3-widget-factory)
> +
> +    for program in ''${demos[@]}; do
> +      wrapProgram $dev/bin/$program \
> +        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$dev/share/gsettings-schemas/${pname}-${version}"

Should these be wrapped for darwin?
