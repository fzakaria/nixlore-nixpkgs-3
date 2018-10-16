From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: Fix-up paths to gio binary
Date: Tue, 16 Oct 2018 15:34:41 +0000
Message-ID: <48548.rc225594355@nixpkgs.nixlore.dev>
In-Reply-To: <48548.patch.e3465c6c7064@nixpkgs.nixlore.dev>
References: <48548@nixpkgs.nixlore.dev> <48548.patch.e3465c6c7064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48548#discussion_r225594355
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -82,6 +82,9 @@ stdenv.mkDerivation rec {
>    doInstallCheck = doCheck;
>  
>    preFixup = ''
> +    for f in $out/bin/*; do
> +       sed -i -e 's#exec $replacement#exec ${glib.bin}/bin/$replacement#' $f

Maybe:

```
substituteInPlace --replace 'exec $replacement' 'exec ${glib.bin}/bin/$replacement'
```
