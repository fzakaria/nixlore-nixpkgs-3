From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 12:15:01 +0000
Message-ID: <81833.rc389622504@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389592398@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389592398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389622504
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +  #compatibility
> +  if [ -x "$APPDIR/squashfs-root" ]; then APPDIR="$APPDIR/squashfs-root"; fi
> +
> +  if [ ! -x "$APPDIR" ]; then
> +    mkdir -p "$(dirname "$APPDIR")"
> +    unpack "$APPIMAGE" "$APPDIR"
> +  else echo "$(basename "$APPIMAGE")" installed in "$APPDIR"
> +  fi

Noticed
