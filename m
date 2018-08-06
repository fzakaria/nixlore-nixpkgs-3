From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Mon, 06 Aug 2018 10:43:12 +0000
Message-ID: <44292.rc207847445@nixpkgs.nixlore.dev>
In-Reply-To: <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev> <44292.patch.9321785bab48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#discussion_r207847445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -0,0 +1,67 @@
> [...]
> +    rm -Rf "$TDIR/vscode_exts_*"
> +}
> +
> +function get_vsixpkg() {
> +    N="$1.$2"
> +
> +    # Create a tempdir for the extension download
> +    EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)

If the script is aborted this, it would leave a temporary directory.
You can install an error handler to cleanup the directory when the function returns

```
EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
trap "rm -rf $EXTTMP; trap - RETURN EXIT" RETURN EXIT
```
