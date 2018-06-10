From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: init
Date: Sun, 10 Jun 2018 17:59:51 +0000
Message-ID: <41762.rc194265225@nixpkgs.nixlore.dev>
In-Reply-To: <41762.patch.f38459442af8@nixpkgs.nixlore.dev>
References: <41762@nixpkgs.nixlore.dev> <41762.patch.f38459442af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41762#discussion_r194265225
X-GitHub-Login: Ma27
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

shouldn't this happen *after* the `[ ! -x ... ]` check? Now you'd have to specify absolute paths when cd-ing into `$SQUASHFS_ROOT` and checking paths afterwords
