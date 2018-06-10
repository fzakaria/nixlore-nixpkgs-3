From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Sun, 10 Jun 2018 21:45:36 +0000
Message-ID: <41762.rc194271409@nixpkgs.nixlore.dev>
In-Reply-To: <41762.rc194265225@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev> <41762.rc194265225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#discussion_r194271409
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  runScript = writeScript "appimage-exec" ''
> +    #!${stdenv.shell}
> +    export SQUASHFS_ROOT="$(mktemp -d)"
> +    export APPDIR="$SQUASHFS_ROOT/squashfs-root"
> +    export APPIMAGE_SILENT_INSTALL=1
> +
> +    cd "$SQUASHFS_ROOT"

Well spotted, thank you. Should work with relative and absolute paths now (tested a few times)
