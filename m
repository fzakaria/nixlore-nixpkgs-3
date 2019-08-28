From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 17:08:34 +0000
Message-ID: <67613.rc318694625@nixpkgs.nixlore.dev>
In-Reply-To: <67613.patch.08d3c59d2084@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev> <67613.patch.08d3c59d2084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#discussion_r318694625
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -27,30 +24,29 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace ykman-gui/deployment.pri \
> +      --replace /usr/bin $out/bin
>    '';
>  
> -  buildInputs = [ pythonPackages.python qtbase qtgraphicaleffects qtquickcontrols qtquickcontrols2 pyotherside ];
> +  buildInputs = [ python3Packages.python qtbase qtgraphicaleffects qtquickcontrols qtquickcontrols2 pyotherside ];
> +
> +  nativeBuildInputs = [ python3Packages.wrapPython qmake ];

`wrapPython` isn't going to do anything to the files in this package.
You could however get it to apply its sed expression to the `ykman-cli.py` file, and then I think you shouldn't need the `PYTHONPATH` wrapper.
