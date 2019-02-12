From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 06:06:29 +0000
Message-ID: <55587.rc255813794@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255731739@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255731739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255813794
X-GitHub-Login: avdv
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

That seems to be a standard attribute, given what @Ma27 said about the `name` attribute. So, I am removing `name` assignment.
