From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSettings schema of installed software not available to gsettings program or dconf-editor
Date: Tue, 02 Jan 2018 01:00:46 +0000
Message-ID: <33277.c354689755@nixpkgs.nixlore.dev>
In-Reply-To: <33277@nixpkgs.nixlore.dev>
References: <33277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in the mailing list:

> The problem is, gsettings (or dconf-editor) expect the schemas in some concrete locations. That obviously fails with Nix, where the schemas are spread throughout the nix store. You can provide the location manually
>
>     env XDG_DATA_DIRS=/nix/store/k5zrf5gz97938mymfsawgfncyyv1caly-gedit-3.22.1/share/gsettings-schemas/gedit-3.22.1
>     gsettings list-schemas
>
> but it is not very convenient. Alternately, you could use a script like this:
>
> ```bash
> #!/usr/bin/env nix-shell
> #!nix-shell -i bash -p glib.dev
> schemas=""
> for p in $NIX_PROFILES; do
>     if [[ -d "$p" ]]; then
>         for d in $(nix-store --query --references "$p"); do
>             schemas_dir=$(echo "$d"/share/gsettings-schemas/*)
>             if [[ -d "$schemas_dir/glib-2.0/schemas" ]]; then
>                 schemas="$schemas${schemas:+:}$schemas_dir"
>             fi
>         done
>     fi
> done
> env XDG_DATA_DIRS=$schemas gsettings "$@"
> ```

As fair as I know, NixOS does not add the schema paths to environment’s `XDG_DATA_DIRS`. If you see any in the `gsettings list-schemas` command, they probably come from `services.xserver.desktopManager.gnome3.extraGSettingsOverridePackages` option.

**Edit:** Fixed the `XDG_DATA_DIRS` directory in the script.
