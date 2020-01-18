From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Sat, 18 Jan 2020 00:38:33 +0000
Message-ID: <77796.rc368189562@nixpkgs.nixlore.dev>
In-Reply-To: <77796.patch.00a8de028e93@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev> <77796.patch.00a8de028e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#discussion_r368189562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -35,11 +35,11 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      runHook preCheck
> -    env XDG_DATA_DIRS="$out/share:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS" \
> +    env XDG_DATA_DIRS="$out/share:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_ICON_DIRS:$XDG_DATA_DIRS" \
>        HOME=$(mktemp -d) \
>        xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
>          --config-file=${dbus.daemon}/share/dbus-1/session.conf \
> -        py.test${stdenv.lib.optionalString (xineBackend || !withGstPlugins) " --ignore=tests/plugin/test_replaygain.py"}
> +        py.test ${stdenv.lib.optionalString (xineBackend || !withGstPlugins) " --ignore=tests/plugin/test_replaygain.py"} --ignore=tests/quality --ignore=tests/test_operon.py

```suggestion
        py.test $pytestFlags
```

to go with the above.

```suggestion
        py.test "''$pytestFlags[@]}"
```

would be better but we cannot use that without #72074.
