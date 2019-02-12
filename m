From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 06:10:00 +0000
Message-ID: <55587.rc255814274@nixpkgs.nixlore.dev>
In-Reply-To: <55587.rc255731535@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.rc255731535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255814274
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    substituteInPlace ykman-gui/deployment.pri --replace '/usr/bin' "$out/bin"
> +  '';
> +
> +  buildInputs = [ pythonPackages.python stdenv qt5.qtbase qt5.qtgraphicaleffects qt5.qtquickcontrols qt5.qtquickcontrols2 pyotherside ];
> +
> +  buildPhase = ''
> +    qmake
> +    make

Oh, of course. That's just because I started from a "normal" `callPackage` until I found out about the `libsForQt5.callPackage` helper.
