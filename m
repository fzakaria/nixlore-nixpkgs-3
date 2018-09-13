From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Thu, 13 Sep 2018 05:44:24 +0000
Message-ID: <43390.rc217265421@nixpkgs.nixlore.dev>
In-Reply-To: <43390.rc217120532@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev> <43390.rc217120532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#discussion_r217265421
X-GitHub-Login: nyanloutre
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

Yes it was meant to be a temporary fix
