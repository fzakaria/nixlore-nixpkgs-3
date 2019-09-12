From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gtk3.setupHook: clear icon-theme.cache in preFixup
Date: Thu, 12 Sep 2019 14:54:19 +0000
Message-ID: <68552.rc323787257@nixpkgs.nixlore.dev>
In-Reply-To: <68552.patch.b3995d40beea@nixpkgs.nixlore.dev>
References: <68552@nixpkgs.nixlore.dev> <68552.patch.b3995d40beea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68552#discussion_r323787257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/gtk3-setup-hook.sh b/pkgs/development/libraries/gtk/gtk3-setup-hook.sh
> @@ -1,10 +1,29 @@
> [...]
>          sed 's|Created by .*bin/gtk-query-|Created by bin/gtk-query-|' -i "$f"
>      fi
>  }
>  
> +# Packages often run gtk-update-icon-cache to include their icons in themes’ icon cache.
> +# However, since each package is installed to its own prefix, the files will only collide.
> +dropIconThemeCache() {
> +    if [[ -z "${dontDropIconThemeCache:-}" ]]; then

What if an icon theme also installs hicolor icons and generates a cache for hicolor.
Should we remove those even if `dontDropIconThemeCache` is true?
