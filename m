From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Wed, 12 Sep 2018 17:26:14 +0000
Message-ID: <43390.rc217120532@nixpkgs.nixlore.dev>
In-Reply-To: <43390.patch.1004dae35685@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev> <43390.patch.1004dae35685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#discussion_r217120532
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
> @@ -51,18 +52,20 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    mv $out/${python.sitePackages}/homeless-shelter/.local/share $out
> +    rm -rf $out/${python.sitePackages}/homeless-shelter
>  
>      substituteInPlace $out/share/applications/electron-cash.desktop \
>        --replace "Exec=electron-cash %u" "Exec=$out/bin/electron-cash %u"
> +
> +    wrapProgram $out/bin/electron-cash \
> +      --prefix QT_PLUGIN_PATH : ${qtbase}/lib/qt-5.${lib.versions.minor qtbase.version}/plugins

While this may make the applications work, this is something that will need to be cleaned up after an actual fix is built into nixpkgs, such as #44047. (Nothing to do, just remarking; this will cross-reference in the PR.)
