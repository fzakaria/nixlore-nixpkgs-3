From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 21:59:53 +0000
Message-ID: <55587.rc256164987@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255731739@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255731739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r256164987
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  qmlPath = qmlLib: "${qmlLib}/${qt5.qtbase.qtQmlPrefix}";
> +
> +  qml2ImportPath = lib.concatMapStringsSep ";" qmlPath [
> +    qt5.qtbase.bin qt5.qtdeclarative.bin pyotherside qt5.qtquickcontrols qt5.qtquickcontrols2.bin qt5.qtgraphicaleffects
> +  ];
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

I obviously didn't explain this well enough: you can either use `pname` (and `version`) which is concatenated to `${pname}-${version}` or simply use a `name` attribute. The first option has been implemented for convenience reasons, the latter is more commonly used.
