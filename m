From: "101100" <101100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: fix tests
Date: Fri, 17 Jan 2020 17:24:36 +0000
Message-ID: <77796.rc368049706@nixpkgs.nixlore.dev>
In-Reply-To: <77796.rc368032277@nixpkgs.nixlore.dev>
References: <77796@nixpkgs.nixlore.dev> <77796.rc368032277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77796#discussion_r368049706
X-GitHub-Login: 101100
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
> +        py.test ${stdenv.lib.optionalString (xineBackend || !withGstPlugins) " --ignore=tests/plugin/test_replaygain.py"} --ignore=tests/quality

No, that is part of the testing script in the quodlibet project that this is not running.  It seems that this build script runs the tests directly instead and errored with `--no-quality`.

Here is where it is defined in quodlibet:

https://github.com/quodlibet/quodlibet/blob/30293621f466cbc0076ed2db703702ef0234a853/quodlibet/gdist/tests.py#L42
