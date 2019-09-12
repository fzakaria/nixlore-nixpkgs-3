From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gtk3.setupHook: clear icon-theme.cache in preFixup
Date: Thu, 12 Sep 2019 13:35:19 +0000
Message-ID: <68552.rc323742975@nixpkgs.nixlore.dev>
In-Reply-To: <68552.patch.b3995d40beea@nixpkgs.nixlore.dev>
References: <68552@nixpkgs.nixlore.dev> <68552.patch.b3995d40beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68552#discussion_r323742975
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/gtk3-setup-hook.sh b/pkgs/development/libraries/gtk/gtk3-setup-hook.sh
> @@ -1,10 +1,29 @@
> [...]
> +# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
> +# However, since each package is installed to its own prefix, the files will only collide.
> +dropIconThemeCache() {
> +    if [[ -z "${dontDropIconThemeCache:-}" ]]; then
> +        local icondir="${out:?}/share/icons"
> +        if [[ -d "${icondir}" ]]; then
> +            # App icons are supposed to go to hicolor theme, since it is a fallback theme as per [icon-theme-spec], but some might still choose to install stylized icons to other themes.
> +            find "${icondir}" -name 'icon-theme.cache' -print0 \

So we're removing all icon-theme.cache with this, where before it was just the one's that were most frequent to collide.
We should check for icon themes that have gtk3 in `buildInputs` and be sure to set `dontDropIconThemeCache`.
