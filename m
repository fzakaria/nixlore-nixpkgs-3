From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Fix #78803
Date: Sun, 01 Mar 2020 23:44:25 +0000
Message-ID: <81475.rc386153352@nixpkgs.nixlore.dev>
In-Reply-To: <81475.rc386152866@nixpkgs.nixlore.dev>
References: <81475@nixpkgs.nixlore.dev> <81475.rc386152866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81475#discussion_r386153352
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -2,13 +2,43 @@
>  gappsWrapperArgs=()
>  
>  find_gio_modules() {
> -    if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A "$1/lib/gio/modules")" ] ; then
> +    if [ -d "$1"/lib/gio/modules ] && [ -n "$(ls -A $1/lib/gio/modules)" ] ; then

nope
```
In pkgs/build-support/setup-hooks/wrap-gapps-hook.sh line 5:
    if [ -d "$1/lib/gio/modules" ] && [ -n "$(ls -A $1/lib/gio/modules)" ] ; then
                                                    ^-- SC2086: Double quote to prevent globbing and word splitting.
```

weird, will fix.
