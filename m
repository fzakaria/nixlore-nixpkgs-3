From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix gnome-shell-extensions-3.28.0
Date: Tue, 03 Apr 2018 13:58:11 +0000
Message-ID: <38390.rc178833040@nixpkgs.nixlore.dev>
In-Reply-To: <38390.patch.43ce9b93f536@nixpkgs.nixlore.dev>
References: <38390@nixpkgs.nixlore.dev> <38390.patch.43ce9b93f536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38390#discussion_r178833040
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix
> @@ -16,13 +17,42 @@ stdenv.mkDerivation rec {
> [...]
> +    for f in $extensiondir/*; do
> +      name=`basename ''${f%%@*}`
> +      uuid=$name@gnome-shell-extensions.gcampax.github.com
> +      schema=$schemadir/org.gnome.shell.extensions.$name.gschema.xml
> +
> +      if [ -f $schema ]; then
> +        mkdir $f/schemas
> +        cp $schema $f/schemas;

Symlink should be enough.
