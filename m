From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 14:48:15 +0000
Message-ID: <67613.rc318624421@nixpkgs.nixlore.dev>
In-Reply-To: <67613.patch.08d3c59d2084@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev> <67613.patch.08d3c59d2084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#discussion_r318624421
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -27,30 +24,29 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ wrapQtAppsHook python3.pkgs.wrapPython qmake ];
> -
>    postPatch = ''
> -    substituteInPlace ykman-gui/deployment.pri --replace '/usr/bin' "$out/bin"
> +    substituteInPlace ykman-gui/deployment.pri \
> +      --replace /usr/bin $out/bin

Why did you change this line? Did you ran some linter tool? But then, why didn't you also change a similar line for the `substituteInPlace` call at line 54?

Usually, I am in favor of proper quoting, to be safe. But at least it should be consistent in the same file.
